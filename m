From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Thu, 16 Sep 2021 11:29:44 +0000
Message-ID: <138064.c920819951@nixpkgs.nixlore.dev>
In-Reply-To: <138064@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#issuecomment-920819951
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm new to Nix / NixOS so I've got several questions:

1. How to distinguish the `buildInputs` from `nativeBuildInputs` of a library package that does not produce an executable?
2. ~Is it ok to add all dependencies as `nativeBuildInputs` for _library_ packages?~ This currently works but may break in the future.
3. Why do I not have to use `wrapQtAppsHook`? Is it because I'm building from source?
4. Are the `.nix` files in the correct directories? I could also think of `pkgs/applications/misc/ksnip`. What's the difference between `tools` and `applications` here?
