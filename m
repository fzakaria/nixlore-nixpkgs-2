From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.easyScreenCast: init at unstable-2020-11-25
Date: Wed, 25 Nov 2020 12:50:03 +0000
Message-ID: <104888.rc530349769@nixpkgs.nixlore.dev>
In-Reply-To: <104888.patch.db6178b797de@nixpkgs.nixlore.dev>
References: <104888@nixpkgs.nixlore.dev> <104888.patch.db6178b797de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104888#discussion_r530349769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26067,6 +26067,7 @@ in
>      draw-on-your-screen = callPackage ../desktops/gnome-3/extensions/draw-on-your-screen { };
>      drop-down-terminal = callPackage ../desktops/gnome-3/extensions/drop-down-terminal { };
>      emoji-selector = callPackage ../desktops/gnome-3/extensions/emoji-selector { };
> +    easyScreenCast = callPackage ../desktops/gnome-3/extensions/EasyScreenCast { };

this should be alphabetical.
