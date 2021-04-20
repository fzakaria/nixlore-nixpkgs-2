From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 100: openssh-8.4p1: 1 advisory [7.1]
Date: Tue, 20 Apr 2021 05:40:36 +0000
Message-ID: <116904.c822988567@nixpkgs.nixlore.dev>
In-Reply-To: <116904@nixpkgs.nixlore.dev>
References: <116904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116904#issuecomment-822988567
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that openssh 8.5 is in the repos, so I assume this issue should be fixed by https://github.com/NixOS/nixpkgs/pull/116431?

The packages `openssh_hpn`  and `openssh_gssapi` are still on version `8.4p1` but in the [default.nix](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/networking/openssh/default.nix) file it is marked as:
```
    extraMeta.knownVulnerabilities = [
      "CVE-2021-28041"
    ];
```

Question is, can this Ticket be closed or is still some action necessary / desired?

(cherrypick for 20.09 is also done: https://github.com/NixOS/nixpkgs/commit/8aabb847ab9350d94435454d21443a874fe289cd)
