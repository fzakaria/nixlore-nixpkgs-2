From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create a directory-category for terminal emulators
Date: Thu, 29 Oct 2020 02:26:24 +0000
Message-ID: <101894.rc513886676@nixpkgs.nixlore.dev>
In-Reply-To: <101894.rc513876835@nixpkgs.nixlore.dev>
References: <101894@nixpkgs.nixlore.dev> <101894.rc513876835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101894#discussion_r513886676
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -669,11 +669,113 @@ in
>  
>    albert = libsForQt5.callPackage ../applications/misc/albert {};
>  
> +  ### APPLICATIONS/TERMINAL-EMULATORS
> +

This file is a particular mess. I will create another pull request in order to cleanup this a bit - after all, I just searched the first occurrence of a terminal emulator and put everything after that.
