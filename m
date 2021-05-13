From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Thu, 13 May 2021 20:19:27 +0000
Message-ID: <120479.rc632079305@nixpkgs.nixlore.dev>
In-Reply-To: <120479.r659267483@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.r659267483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r632079305
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manimpango/pangocairo.patch b/pkgs/development/python-modules/manimpango/pangocairo.patch
> @@ -0,0 +1,21 @@
> +diff --git a/setup.py b/setup.py

Perhaps this could be done using `substituteInPlace`, to avoid breakage in future updates?
