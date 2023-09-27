From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Wed, 27 Sep 2023 02:48:05 +0000
Message-ID: <256760.rc1337983471@nixpkgs.nixlore.dev>
In-Reply-To: <256760.rc1337960053@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev> <256760.rc1337960053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#discussion_r1337983471
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openpgl/dev.patch b/pkgs/by-name/op/openpgl/dev.patch
> @@ -0,0 +1,38 @@
> +diff --git a/cmake/FindTBB.cmake b/cmake/FindTBB.cmake

Ack! Had it leftover from before and got added in when I renamed `default.nix` → `package.nix` and did a `git add` :see_no_evil: . Fixed.
