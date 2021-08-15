From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Sun, 15 Aug 2021 10:45:08 +0000
Message-ID: <134007.rc689069492@nixpkgs.nixlore.dev>
In-Reply-To: <134007@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689069492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
> @@ -159,6 +159,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    file-roller = callPackage ./apps/file-roller { };
>  
> +  fragments = callPackage ./apps/fragments { };

We are trying to move non-core stuff out of `gnome` namespace.
