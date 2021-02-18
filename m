From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.28.5 -> 0.28.6
Date: Thu, 18 Feb 2021 09:42:23 +0000
Message-ID: <113573.c781216953@nixpkgs.nixlore.dev>
In-Reply-To: <113573@nixpkgs.nixlore.dev>
References: <113573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113573#issuecomment-781216953
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113573` at 4ab7e262 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- terragrunt <https://gist.github.com/8a2e3986f858888baa8cb154ccaf61eb>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/terragrunt/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
