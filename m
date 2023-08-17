From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] budgie.magpie: init at 0.9.2, replace Mutter with it on Budgie
Date: Thu, 17 Aug 2023 02:20:06 +0000
Message-ID: <249312.rc1296604226@nixpkgs.nixlore.dev>
In-Reply-To: <249312.patch.f0da6992b9dc@nixpkgs.nixlore.dev>
References: <249312@nixpkgs.nixlore.dev> <249312.patch.f0da6992b9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249312#discussion_r1296604226
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/budgie-desktop/default.nix b/pkgs/desktops/budgie/budgie-desktop/default.nix
> @@ -47,6 +49,20 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = [
> +    # Drop all Vapi files that aren't included with Vala

I prefer using the [PR title](https://github.com/BuddiesOfBudgie/budgie-desktop/pull/392/files) here, since the commit message [looks wrong](https://gitlab.gnome.org/GNOME/vala/-/tree/main/vapi) :joy: 

```suggestion
    # Drop all Vapi files that are already included with Vala
```
