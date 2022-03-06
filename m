From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Sun, 06 Mar 2022 04:29:05 +0000
Message-ID: <160972.rc820178656@nixpkgs.nixlore.dev>
In-Reply-To: <160972.rc820144892@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.rc820144892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r820178656
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -8,8 +8,18 @@
>  , isNixOS ? false
>  
>  , enableXWayland ? true
> +, systemdSupport ? stdenv.isLinux
> +, dbusSupport ? true

i think the github syntax highlighter does that because the comma color in the nix syntax highlighting is similar to the removed color
