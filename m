From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:25:48 +0000
Message-ID: <217428.rc1145304449@nixpkgs.nixlore.dev>
In-Reply-To: <217428.r1353340651@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.r1353340651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145304449
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/wrapped.nix b/pkgs/development/compilers/emscripten/wrapped.nix
> @@ -0,0 +1,84 @@
> +# TODO ATN: this is missing a lot of features that cc-wrapper has, but cc-wrapper also has features that conflict with emscripten. What to do?

Can you explain in a bit more detail what the conflicts are?
