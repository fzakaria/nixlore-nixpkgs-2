From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2
Date: Mon, 13 Feb 2023 17:55:14 +0000
Message-ID: <216145.rc1104838227@nixpkgs.nixlore.dev>
In-Reply-To: <216145.rc1104830456@nixpkgs.nixlore.dev>
References: <216145@nixpkgs.nixlore.dev> <216145.rc1104830456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216145#discussion_r1104838227
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/src.json b/pkgs/development/tools/analysis/ida-free/src.json
> @@ -0,0 +1,30 @@
> +{
> +  "armv7a-darwin": {
> +    "contentLength": 78445250,
> +    "hash": "sha256:b77a56913d669240b53f1cfd2deec20c3f4b00cbf286bedae46172e11f06431a",
> +    "lastModified": "2023-01-24T14:55:09+0000",
> +    "url": "https://out7.hex-rays.com/files/arm_idafree82_mac.app.zip",

maybe this could be simpler with a smart downloader like aria2

feel free to create something like pkgs/build-support/fetchhttpmirrors/
