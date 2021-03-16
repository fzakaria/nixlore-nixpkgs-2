From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwin: Unwrap executable name for desktop file search
Date: Tue, 16 Mar 2021 20:16:25 +0000
Message-ID: <116549.rc595509493@nixpkgs.nixlore.dev>
In-Reply-To: <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
References: <116549@nixpkgs.nixlore.dev> <116549.patch.1ba208004689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116549#discussion_r595509493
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

```suggestion
    ./0003-NixOS-Unwrap-executable-name-for-.desktop-search.patch
```
