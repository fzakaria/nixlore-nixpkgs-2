From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cde-gtk-theme: init at 1.3
Date: Mon, 01 Jun 2020 11:31:57 +0000
Message-ID: <89163.rc433182892@nixpkgs.nixlore.dev>
In-Reply-To: <89163.rc432904300@nixpkgs.nixlore.dev>
References: <89163@nixpkgs.nixlore.dev> <89163.rc432904300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89163#discussion_r433182892
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,8 @@ in
>  
>    castxml = callPackage ../development/tools/castxml { };
>  
> +  cdetheme = callPackage ../data/themes/cdetheme { };

@romildo There is no common name really. They call tarball "cdetheme" on gnome-look, repo "cde-motif-theme" on github, "CDE / Motif theme" in titles.
