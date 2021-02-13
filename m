From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombadillo: add man page
Date: Sat, 13 Feb 2021 19:45:37 +0000
Message-ID: <113029.c778668477@nixpkgs.nixlore.dev>
In-Reply-To: <113029@nixpkgs.nixlore.dev>
References: <113029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113029#issuecomment-778668477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113029` at 65cd6010 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- bombadillo <https://gist.github.com/c02e6ca917dc68621be5aec3ca345cef>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/bombadillo/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
