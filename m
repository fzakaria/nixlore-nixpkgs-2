From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libremines: init at 1.9.1
Date: Tue, 06 Jun 2023 14:51:43 +0000
Message-ID: <236291.rc1219799222@nixpkgs.nixlore.dev>
In-Reply-To: <236291.patch.71580b8cbb8f@nixpkgs.nixlore.dev>
References: <236291@nixpkgs.nixlore.dev> <236291.patch.71580b8cbb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236291#discussion_r1219799222
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22214,6 +22214,8 @@ with pkgs;
>          CoreServices;
>    };
>  
> +  libremines = libsForQt5.callPackage ../games/libremines { };

Looks like upstream [supports Qt 6](https://github.com/Bollos00/LibreMines/blob/fe9c638d4af2555d2e1315314a60b7987ec44e1d/CMakeLists.txt#L27)?
