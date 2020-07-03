From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chewing-editor: init at 0.1.1 Add package `chewing-editor`
Date: Fri, 03 Jul 2020 23:10:22 +0000
Message-ID: <91270.rc449717461@nixpkgs.nixlore.dev>
In-Reply-To: <91270.rc443387087@nixpkgs.nixlore.dev>
References: <91270@nixpkgs.nixlore.dev> <91270.rc443387087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91270#discussion_r449717461
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3400,6 +3400,8 @@ in
>  
>    fcitx-configtool = callPackage ../tools/inputmethods/fcitx/fcitx-configtool.nix { };
>  
> +  chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };

Alphabetical order doesn't really matter and it is hard to check/enforce, so it doesn't happen. Just give it your best effort. Don't put stuff at the bottom though, because that is just asking for a merge conflict.
