From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-shepherd: 0.8.1 -> 0.9.3
Date: Sat, 24 Dec 2022 21:44:31 +0000
Message-ID: <206317.rc1056875689@nixpkgs.nixlore.dev>
In-Reply-To: <206317.patch.864343536f70@nixpkgs.nixlore.dev>
References: <206317@nixpkgs.nixlore.dev> <206317.patch.864343536f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206317#discussion_r1056875689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/gnu-shepherd/default.nix b/pkgs/misc/gnu-shepherd/default.nix
> @@ -1,24 +1,23 @@
> [...]
> +  buildInputs = [ guile guile-fibers ];
>    nativeBuildInputs = [ pkg-config guile ];
>  
>    meta = with lib; {
>      homepage = "https://www.gnu.org/software/shepherd/";
> -    description = "Service manager that looks after the herd of system services";
> +    description =
> +      "Service manager that looks after the herd of system services";

```suggestion
    description = "Service manager that looks after the herd of system services";
```
