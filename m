From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: 40.2 -> 40.3
Date: Tue, 13 Jul 2021 01:56:24 +0000
Message-ID: <129923.r704678407@nixpkgs.nixlore.dev>
In-Reply-To: <129923@nixpkgs.nixlore.dev>
References: <129923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129923#pullrequestreview-704678407
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-software/40/gnome-software-40.3.news) look okay:

> Version 40.3
> =============
> 
> Released: 2021-07-09
> 
> This is a stable release with the following changes:
>  * Fix a bug where app sources appeared in the header of the Updates tab
>  * **Automatically install application updates, depending on the type of application and user config** – [still](https://gitlab.gnome.org/GNOME/gnome-software/-/commit/69ba099e9d49979a6dacdcd879d98f72744d298a) opt-in
>  * Avoid extra vertical space in the featured apps carousel
>  * **Include apps from disabled repos in Shell Overview search results** – [weird](https://gitlab.gnome.org/GNOME/gnome-software/-/commit/b5fdbd20dcd2508a5bad97fb1461472a78addc50) but okay
>  * Distinguish between download size and installed size for PackageKit apps
>  * Properly update the "Last checked" timestamp on the Updates tab
>  * Fix a crash that sometimes happens when clicking on the Website button on a details page
>  * Fix a bug where the list of sources for an application was sometimes incomplete
> 
> Translation updates:
>  * Belarusian
> 

Commits: https://gitlab.gnome.org/GNOME/gnome-software/-/compare/40.2...40.3

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
