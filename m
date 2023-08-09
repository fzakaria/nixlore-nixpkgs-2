From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker-*: 1.0.0 -> 1.0.1
Date: Wed, 09 Aug 2023 06:39:13 +0000
Message-ID: <248069.rc1288017001@nixpkgs.nixlore.dev>
In-Reply-To: <248069.patch.04e985ec26d2@nixpkgs.nixlore.dev>
References: <248069@nixpkgs.nixlore.dev> <248069.patch.04e985ec26d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248069#discussion_r1288017001
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json b/pkgs/development/tools/continuous-integration/woodpecker/woodpecker-package.json
> @@ -8,7 +8,7 @@
>    },
>    "scripts": {
>      "start": "vite",
> -    "build": "vite build",
> +    "build": "vite build --base=/BASE_PATH",

I foresee an issue here, I'll try building this at some point today.
