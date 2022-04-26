From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: network_cmds fails to build on unstable and master
Date: Tue, 26 Apr 2022 17:46:13 +0000
Message-ID: <168977.c1110080506@nixpkgs.nixlore.dev>
In-Reply-To: <168977@nixpkgs.nixlore.dev>
References: <168977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168977#issuecomment-1110080506
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode @jwiegley, with #170454:
```
nix-build $NIXPKGS -A darwin.network_cmds
/nix/store/kpxbfp6bcc2m4zk1zqnd89r2vzc6lhf4-network_cmds-481.20.1
```

Haven't yet rebuilt more than that, but it seems like it may generally be the fix.
