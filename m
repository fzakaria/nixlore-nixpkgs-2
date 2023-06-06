From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremines: init at 1.9.1
Date: Tue, 06 Jun 2023 14:57:28 +0000
Message-ID: <236291.rc1219808891@nixpkgs.nixlore.dev>
In-Reply-To: <236291.rc1219799222@nixpkgs.nixlore.dev>
References: <236291@nixpkgs.nixlore.dev> <236291.rc1219799222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236291#discussion_r1219808891
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22214,6 +22214,8 @@ with pkgs;
>          CoreServices;
>    };
>  
> +  libremines = libsForQt5.callPackage ../games/libremines { };

You are correct, but should I keep both or switch to qt6?
