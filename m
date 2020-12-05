From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Startx improvements
Date: Sat, 05 Dec 2020 07:10:55 +0000
Message-ID: <100774.rc536532921@nixpkgs.nixlore.dev>
In-Reply-To: <100774.rc536405287@nixpkgs.nixlore.dev>
References: <100774@nixpkgs.nixlore.dev> <100774.rc536405287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100774#discussion_r536532921
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -638,6 +638,7 @@ self: super:
>        if (!isDarwin)
>        then {
>          outputs = [ "out" "dev" ];
> +        patches = [ ./dont-create-logdir.patch ];

The commit message has a rather lengthy explanation already, I didn't want to bloat the code.

`dont-create-logdir-during-build` would be a better name for the patch though.
