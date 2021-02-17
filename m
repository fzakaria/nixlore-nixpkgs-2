From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.3 -> 1.8.4
Date: Wed, 17 Feb 2021 21:44:14 +0000
Message-ID: <113519.c780874491@nixpkgs.nixlore.dev>
In-Reply-To: <113519@nixpkgs.nixlore.dev>
References: <113519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113519#issuecomment-780874491
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113519` at b073b09a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argocd <https://gist.github.com/4724614499dee5497e767850b97b491e>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/argocd/default.nix:21:3:
```
   |
21 |   buildFlagsArray = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113519` at b073b09a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- argocd <https://gist.github.com/cb9e89683cabe22e72c5dc281aa3037b>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/argocd/default.nix:21:3:
```
   |
21 |   buildFlagsArray = ''
   |   ^
```
