From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Sat, 15 Aug 2020 15:24:19 +0000
Message-ID: <95412.rc471000242@nixpkgs.nixlore.dev>
In-Reply-To: <95412.r467991711@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.r467991711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r471000242
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    appmenu-gtk-module = "${fetchFromGitHub {
> +      owner = "rilian-la-te";
> +      repo = "vala-panel-appmenu";
> +      rev = version;
> +      fetchSubmodules = true;
> +
> +      sha256 = "0fp8d38sjxpx8xpq0hxm67p7clhc3cbag581srxba6rhdcj5brkd";
> +      }}/subprojects/appmenu-gtk-module";

just set the fetchFromGitHub as `src` (and set `sourceRoot` if needed).
