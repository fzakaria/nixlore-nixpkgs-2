From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hstr: add darwin support
Date: Sun, 13 Dec 2020 10:34:35 +0000
Message-ID: <106798.rc541896605@nixpkgs.nixlore.dev>
In-Reply-To: <106798.patch.58d406b5163f@nixpkgs.nixlore.dev>
References: <106798@nixpkgs.nixlore.dev> <106798.patch.58d406b5163f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106798#discussion_r541896605
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hstr/default.nix b/pkgs/applications/misc/hstr/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>      description = "Shell history suggest box - easily view, navigate, search and use your command history";
>      license = stdenv.lib.licenses.asl20;
>      maintainers = [ stdenv.lib.maintainers.matthiasbeyer ];
> -    platforms = with stdenv.lib.platforms; linux; # Cannot test others
> +    platforms = with stdenv.lib.platforms; linux ++ darwin; # Cannot test others

If you tested it and it works, you can remove the `# Cannot test others` note.
