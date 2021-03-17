From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Wed, 17 Mar 2021 18:27:27 +0000
Message-ID: <116549.rc596281304@nixpkgs.nixlore.dev>
In-Reply-To: <116549.rc595509493@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev> <116549.rc595509493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#discussion_r596281304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kwin/default.nix b/pkgs/desktops/plasma-5/kwin/default.nix
> @@ -37,6 +37,7 @@ mkDerivation {
>    patches = [
>      ./0001-follow-symlinks.patch
>      ./0002-xwayland.patch
> +    ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch

Shouldn't git name them continues when you export them all at once?
