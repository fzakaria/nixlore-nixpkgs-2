From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-software: 40.1 -> 40.2
Date: Sat, 05 Jun 2021 09:52:15 +0000
Message-ID: <125771.r676767295@nixpkgs.nixlore.dev>
In-Reply-To: <125771@nixpkgs.nixlore.dev>
References: <125771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125771#pullrequestreview-676767295
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://ftp.gnome.org/pub/GNOME/sources/gnome-software/40/gnome-software-40.2.news) look okay:

> #### Version 40.2
> 
> Released: 2021-06-04
> 
> This is a stable release with the following changes:
> * Avoid spurious polkit prompts by the PackageKit plugin for background operations
> * Handle NULL OS name or version
> * Fix a crash related to version history gathering
> * Fix a crash when a Flatpak component had been renamed
> * Improve error reporting when low on disk space for Flatpak
> * Fix a deadlock after Flatpak changes from the command line
> * Fix list of alternative application sources to not show duplicates
> * Fix application icon loading for already cached icons
> * Fix crash loading empty DEP-11 data
> * Fix update of related Flatpak runtimes
> * Fix automatic download of pending updates
> * Consider only critical updates as important
> 
> Translation updates:
> * Basque
> * Bokmål, Norwegian
> * Catalan
> * Friulian
> * Occitan (post 1500)
>

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
