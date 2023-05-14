From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chipsec: 1.8.1 -> 1.10.6; unbreak
Date: Sun, 14 May 2023 18:57:46 +0000
Message-ID: <231806.rc1193193604@nixpkgs.nixlore.dev>
In-Reply-To: <231806.rc1193160865@nixpkgs.nixlore.dev>
References: <231806@nixpkgs.nixlore.dev> <231806.rc1193160865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231806#discussion_r1193193604
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/chipsec/default.nix b/pkgs/tools/security/chipsec/default.nix
> @@ -4,21 +4,22 @@
>  , kernel ? null
>  , libelf
>  , nasm
> +, pahole

kernel was already present, reusing using `lib.optional withDriver`.
