From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 15:11:04 +0000
Message-ID: <153497.rc780326074@nixpkgs.nixlore.dev>
In-Reply-To: <153497.rc780323147@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev> <153497.rc780323147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#discussion_r780326074
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23445,6 +23445,8 @@ with pkgs;
>  
>    go-font = callPackage ../data/fonts/go-font { };
>  
> +  graphite-gtk-theme = callPackage ../data/themes/graphite { };

I remember that years ago there was a discussion about naming themes. The conclusion was that it would be better to use only the theme name (instead of the package name) as the directory name.

_If I find the link to the discussion, I will place it here._
