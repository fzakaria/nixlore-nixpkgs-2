From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.28.4 -> 0.28.5
Date: Tue, 16 Feb 2021 17:57:21 +0000
Message-ID: <113325.c780013701@nixpkgs.nixlore.dev>
In-Reply-To: <113325@nixpkgs.nixlore.dev>
References: <113325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113325#issuecomment-780013701
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113325` at bbbcc6a4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- terragrunt <https://gist.github.com/03783cc0712c878e32d980ab7a4cf67a>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/terragrunt/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
--------

Result of `nixpkgs-review pr 113325` at bbbcc6a4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- terragrunt <https://gist.github.com/e7d6227e0c0798648d509a26dabbbf3f>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/terragrunt/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
