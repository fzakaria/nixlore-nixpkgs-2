From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datovka 4.15.6 -> 4.21.1
Date: Wed, 18 Jan 2023 13:58:53 +0000
Message-ID: <211387.rc1073570242@nixpkgs.nixlore.dev>
In-Reply-To: <211387.patch.f51c543b8b2b@nixpkgs.nixlore.dev>
References: <211387@nixpkgs.nixlore.dev> <211387.patch.f51c543b8b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211387#discussion_r1073570242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/datovka/default.nix b/pkgs/applications/networking/datovka/default.nix
> @@ -2,30 +2,31 @@
> [...]
>  
>    nativeBuildInputs = [ pkg-config ];
>  
>    meta = with lib; {
>      description = "Client application for operating Czech government-provided Databox infomation system";
>      homepage = "https://www.datovka.cz/";
> -    license = licenses.lgpl3;
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
