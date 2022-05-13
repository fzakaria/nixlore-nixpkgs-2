From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.92.0
Date: Fri, 13 May 2022 13:06:28 +0000
Message-ID: <172808.rc872381282@nixpkgs.nixlore.dev>
In-Reply-To: <172808.patch.1b7b0c44bf67@nixpkgs.nixlore.dev>
References: <172808@nixpkgs.nixlore.dev> <172808.patch.1b7b0c44bf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172808#discussion_r872381282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # binary. That constraints derivation to x86_64 architecture.
> +  #
> +  # 2022-05-12 ~kaction
> +  semgrep-core = let
> +    env = {
> +      src = fetchurl {
> +        url =
> +          "https://github.com/returntocorp/semgrep/releases/download/v${version}/semgrep-v${version}-ubuntu-16.04.tgz";

```suggestion
        url = "https://github.com/returntocorp/semgrep/releases/download/v${version}/semgrep-v${version}-ubuntu-16.04.tgz";
```
