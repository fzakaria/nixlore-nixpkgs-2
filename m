From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ballerina: init at 2201.1.0
Date: Fri, 15 Jul 2022 14:32:13 +0000
Message-ID: <181319.rc922225896@nixpkgs.nixlore.dev>
In-Reply-To: <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
References: <181319@nixpkgs.nixlore.dev> <181319.patch.cd3591f562d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181319#discussion_r922225896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ballerina/default.nix b/pkgs/development/compilers/ballerina/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    read result <$out
> +    [[ $result = "Hello, World!" ]]
> +  '';
> +
> +  meta = with lib; {
> +    description = "An open-source programming language for the cloud";
> +    license = licenses.asl20;
> +    platforms = platforms.all;

```suggestion
    platforms = openjdk.meta.platforms;
```
