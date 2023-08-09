From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker-*: 1.0.0 -> 1.0.1
Date: Wed, 09 Aug 2023 12:53:48 +0000
Message-ID: <248069.rc1288437220@nixpkgs.nixlore.dev>
In-Reply-To: <248069.rc1288017001@nixpkgs.nixlore.dev>
References: <248069@nixpkgs.nixlore.dev> <248069.rc1288017001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248069#discussion_r1288437220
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

Ah I had misunderstood what that option meant (I thought it did something on the file-system). Looking at the PR that introduced it, I see that it's part of their support for sub-folder proxying.
