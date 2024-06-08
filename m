From: "Uthar" <Uthar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lem
Date: Sat, 08 Jun 2024 08:37:47 +0000
Message-ID: <250777.c2155875518@nixpkgs.nixlore.dev>
In-Reply-To: <250777@nixpkgs.nixlore.dev>
References: <250777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250777#issuecomment-2155875518
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package the SDL2 variant. Editing works, but I can't connect to LSP and there is an issue with "SDL-SURFACE null pointer" sometimes (when calling M-x documentation-describe-bindings).

Maybe someone else wants to debug: `nix run github:uthar/nixpkgs?rev=27906f65445ea72f33f75cc91a4f5ad717cdd123#lem`

Patches: https://github.com/NixOS/nixpkgs/compare/nixpkgs-unstable...Uthar:nixpkgs:lem-sdl2-scratch.patch
