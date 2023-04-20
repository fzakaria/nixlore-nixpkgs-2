From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs_20: init at 20.0.0
Date: Thu, 20 Apr 2023 04:35:23 +0000
Message-ID: <226983.rc1172070919@nixpkgs.nixlore.dev>
In-Reply-To: <226983.rc1171143900@nixpkgs.nixlore.dev>
References: <226983@nixpkgs.nixlore.dev> <226983.rc1171143900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226983#discussion_r1172070919
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/v20.nix b/pkgs/development/web/nodejs/v20.nix
> @@ -0,0 +1,22 @@
> +{
> +  callPackage,
> +  openssl,
> +  fetchpatch,
> +  python3,
> +  enableNpm ? true,
> +}: let

It was applied automatically by my IDE using alejandra. I've reverted it to be inline with the other node packages. I've got my fingers crossed for RFC0101 🤞
