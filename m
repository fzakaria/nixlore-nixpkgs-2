From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Tue, 04 Jan 2022 12:50:51 +0000
Message-ID: <153364.rc778057227@nixpkgs.nixlore.dev>
In-Reply-To: <153364.rc777972252@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev> <153364.rc777972252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#discussion_r778057227
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -1,91 +1,86 @@
> [...]
> -    ];
> -    versionedNames = [
> -      "Mono\\.Addins"
> -      "Mono\\.Posix"
> -      "Mono\\.Addins\\.Gui"
> -      "Mono\\.Addins\\.Setup"
> -    ];
> +  # TODO: this should be a {pre,post}Fixup instead, however it should be fixed

I changed this comment.
