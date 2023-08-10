From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Thu, 10 Aug 2023 11:40:54 +0000
Message-ID: <248326.rc1289994472@nixpkgs.nixlore.dev>
In-Reply-To: <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.patch.8a31fb772ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1289994472
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # frozen only has internal make and bazel support
> +  # as it only consists of two source files, adding a
> +  # small meson file on the fly is the easiest option for
> +  # cross compilation support
> +  #
> +  # delete if cesanta/frozen#71 gets merged
> +  mesonBuildFile = writeText "meson.build" ''

Write this in a separate file, instead of copy-paste it.
