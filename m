From: "ghedamat" <ghedamat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add uri scheme support to obsidian.desktop file
Date: Wed, 06 Apr 2022 19:11:33 +0000
Message-ID: <157333.rc844303980@nixpkgs.nixlore.dev>
In-Reply-To: <157333.rc796905061@nixpkgs.nixlore.dev>
References: <157333@nixpkgs.nixlore.dev> <157333.rc796905061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157333#discussion_r844303980
X-GitHub-Login: ghedamat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -14,8 +14,9 @@ let
>      desktopName = "Obsidian";
>      comment = "Knowledge base";
>      icon = "obsidian";
> -    exec = "obsidian";
> +    exec = "obsidian %u";
>      categories = "Office";
> +    mimeType = "text/html;x-scheme-handler/obsidian;";

sorry @c0bw3b somehow I missed this! my bad! your suggestion was great!
