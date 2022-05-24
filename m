From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apc-temp-fetch: init at 0.0.1
Date: Tue, 24 May 2022 22:42:08 +0000
Message-ID: <166409.rc881031795@nixpkgs.nixlore.dev>
In-Reply-To: <166409.patch.f84dbdd78eba@nixpkgs.nixlore.dev>
References: <166409@nixpkgs.nixlore.dev> <166409.patch.f84dbdd78eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166409#discussion_r881031795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4342,6 +4342,8 @@ with pkgs;
>  
>    apple-music-electron = callPackage ../applications/audio/apple-music-electron { };
>  
> +  apc-temp-fetch = with python39.pkgs; toPythonApplication apc-temp-fetch;

```suggestion
  apc-temp-fetch = with python3.pkgs; toPythonApplication apc-temp-fetch;
```
