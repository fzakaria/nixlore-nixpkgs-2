From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] varnish60: 6.0.9 -> 6.0.10, varnish70: 7.0.1 -> 7.0.2
Date: Thu, 27 Jan 2022 22:12:25 +0000
Message-ID: <157064.rc794040215@nixpkgs.nixlore.dev>
In-Reply-To: <157064.patch.cf2bdd298b4a@nixpkgs.nixlore.dev>
References: <157064@nixpkgs.nixlore.dev> <157064.patch.cf2bdd298b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157064#discussion_r794040215
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -48,12 +48,12 @@ let
> [...]
>    varnish70 = (common {
> -    version = "7.0.1";
> -    sha256 = "0q265fzarz5530g8lasvfpgks8z1kq1yh7rn88bn2qfly3pmpry4";
> +    version = "7.0.2";
> +    sha256 = "0q9z1iilqwbh5flfy9pl18kxv0yjs5z91c4j81z5pgyjd9d4jjjj";
>    }).overrideAttrs (oA: {
>      patches = [
>        (fetchpatch {

(this patch is still not in the 7.0.x branch)
