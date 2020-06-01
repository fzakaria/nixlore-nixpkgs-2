From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cde-gtk-theme: init at 1.3
Date: Mon, 01 Jun 2020 11:26:14 +0000
Message-ID: <89163.rc433180606@nixpkgs.nixlore.dev>
In-Reply-To: <89163.rc432904300@nixpkgs.nixlore.dev>
References: <89163@nixpkgs.nixlore.dev> <89163.rc432904300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89163#discussion_r433180606
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -159,6 +159,8 @@ in
>  
>    castxml = callPackage ../development/tools/castxml { };
>  
> +  cdetheme = callPackage ../data/themes/cdetheme { };

In general I prefer to use the upstream project name if that is reasonable. It would make it easier to find the package when someone searches for it in NixOS.
