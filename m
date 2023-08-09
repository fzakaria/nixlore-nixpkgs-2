From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker-*: 1.0.0 -> 1.0.1
Date: Wed, 09 Aug 2023 12:03:55 +0000
Message-ID: <248069.rc1288379433@nixpkgs.nixlore.dev>
In-Reply-To: <248069.rc1288017001@nixpkgs.nixlore.dev>
References: <248069@nixpkgs.nixlore.dev> <248069.rc1288017001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248069#discussion_r1288379433
X-GitHub-Login: adamcstephens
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

I was able to build and update my server without issues. UI seems no different.
