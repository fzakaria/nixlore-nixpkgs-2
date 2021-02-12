From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.28.3 -> 0.28.4
Date: Fri, 12 Feb 2021 16:16:33 +0000
Message-ID: <112911.c778290533@nixpkgs.nixlore.dev>
In-Reply-To: <112911@nixpkgs.nixlore.dev>
References: <112911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112911#issuecomment-778290533
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112911` at d9be8402 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- terragrunt <https://gist.github.com/2711b7958367de611728d63871bb180c>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/terragrunt/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
