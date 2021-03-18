From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bslizr: 1.2.10 -> 1.2.12
Date: Thu, 18 Mar 2021 01:05:25 +0000
Message-ID: <116692.c801540288@nixpkgs.nixlore.dev>
In-Reply-To: <116692@nixpkgs.nixlore.dev>
References: <116692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116692#issuecomment-801540288
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116692` at d48984de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bslizr <https://gist.github.com/c83b046e85bb4f2515c6e0f7ad0762dc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/bslizr/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
