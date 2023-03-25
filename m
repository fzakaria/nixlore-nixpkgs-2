From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: 0.10 -> 0.11
Date: Sat, 25 Mar 2023 15:12:27 +0000
Message-ID: <223079.rc1148389048@nixpkgs.nixlore.dev>
In-Reply-To: <223079.patch.b58a559da259@nixpkgs.nixlore.dev>
References: <223079@nixpkgs.nixlore.dev> <223079.patch.b58a559da259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223079#discussion_r1148389048
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sbctl/default.nix b/pkgs/tools/security/sbctl/default.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = pname;
>      rev = version;
> -    hash = "sha256-rjqfWOJRG+9GbNNeRafkNx7Khm/vtGeMlfKkz0qFXJY=";
> +    hash = "sha256-kApPb8X1JCP1XfyVFcoCDd+yrytTKSkNWRHKDA3mGaQ=";
>    };
>  
> -  vendorSha256 = "sha256-3wT/pWKIdEpkLUpOmpKhLA9AyO36LqZBAwamzOUGhFY=";
> +  vendorSha256 = "sha256-WbPYTETTOzqWH+q6fzyDgm0wMScbLWlksLxkDjopF4E=";

```suggestion
  vendorHash = "sha256-WbPYTETTOzqWH+q6fzyDgm0wMScbLWlksLxkDjopF4E=";
```

Maybe just this small update, feel free to self-merge after.
