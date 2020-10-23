From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.45.3 -> 1.47.0
Date: Fri, 23 Oct 2020 21:32:58 +0000
Message-ID: <101500.rc511164798@nixpkgs.nixlore.dev>
In-Reply-To: <101500.patch.a89b8422713e@nixpkgs.nixlore.dev>
References: <101500@nixpkgs.nixlore.dev> <101500.patch.a89b8422713e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101500#discussion_r511164798
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
> @@ -50,6 +39,8 @@ in stdenv.mkDerivation rec {
>  
>    mesonFlags = [
>      "-Dgtk_doc=${if stdenv.isDarwin then "false" else "true"}"
> +    # Needs to be disabled explicitly, for some reason

We enable all auto features by default to be notified when new dependencies are added.
