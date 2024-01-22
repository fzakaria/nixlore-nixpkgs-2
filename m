From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ride: init at 4.5.4097
Date: Mon, 22 Jan 2024 22:08:04 +0000
Message-ID: <250627.rc1462479149@nixpkgs.nixlore.dev>
In-Reply-To: <250627.patch.9261129ce16b@nixpkgs.nixlore.dev>
References: <250627@nixpkgs.nixlore.dev> <250627.patch.9261129ce16b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250627#discussion_r1462479149
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ride/package.nix b/pkgs/by-name/ri/ride/package.nix
> @@ -0,0 +1,130 @@
> +{ lib
> +, stdenv

Do you think we could use stdenvNoCC ?
