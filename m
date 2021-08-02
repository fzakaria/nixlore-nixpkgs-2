From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-cli: init 20200106
Date: Mon, 02 Aug 2021 00:49:30 +0000
Message-ID: <131275.rc680593729@nixpkgs.nixlore.dev>
In-Reply-To: <131275.rc676027783@nixpkgs.nixlore.dev>
References: <131275@nixpkgs.nixlore.dev> <131275.rc676027783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131275#discussion_r680593729
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "telegram-cli";
> +  version = "20200106";
> +
> +  src = fetchFromGitHub {
> +    owner = "kenorb-contrib";
> +    repo = "tg";
> +    rev = "e63c9ddcf391de7f131c5d0849713b2fe14fef11";

It works for me.
