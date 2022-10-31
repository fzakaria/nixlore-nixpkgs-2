From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dict-tok: init at 20220829
Date: Mon, 31 Oct 2022 19:56:25 +0000
Message-ID: <194339.rc1009806685@nixpkgs.nixlore.dev>
In-Reply-To: <194339.patch.4add2dd5c64f@nixpkgs.nixlore.dev>
References: <194339@nixpkgs.nixlore.dev> <194339.patch.4add2dd5c64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194339#discussion_r1009806685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -856,4 +856,28 @@ rec {
> [...]
> +      sha256 = "sha256-RiAODKXPUeIcf8IFcU6Tacehq5S8GYuPTuxEiN2CXD0=";
> +    };
> +
> +    dontBuild = true;
> +
> +    meta = with lib; {
> +      description = "Hunspell dictionary for Toki Pona";
> +      homepage = "https://github.com/somasis/${pname}";

```suggestion
      homepage = "https://github.com/somasis/hunspell-dict-tok";
```
Now I can easily click on the link while reviewing
