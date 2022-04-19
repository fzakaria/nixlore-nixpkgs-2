From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Tue, 19 Apr 2022 15:09:22 +0000
Message-ID: <169296.rc853190657@nixpkgs.nixlore.dev>
In-Reply-To: <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev> <169296.patch.5baa20d7c8bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#discussion_r853190657
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/cmake.patch b/pkgs/development/libraries/qt-6/cmake.patch
> @@ -0,0 +1,175 @@
> +commit e1a868c72a00173a73a83289ba6e69d65452df9e
> +Author: Nick Cao <nickcao@nichi.co>
> +Date:   Tue Apr 19 13:49:59 2022 +0800
> +
> +    patch for nixpkgs

more verbose, please

the goal of this cmake-patching is to make qt work with nix's multi-output build system
where every qt module lives in its own $PREFIX

qt's build system is targetting FHS distros, where everything goes to PREFIX=/usr
