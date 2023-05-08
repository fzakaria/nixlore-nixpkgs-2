From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: `failed to find suitable GL configuration` when using nix on linux mint
Date: Mon, 08 May 2023 11:41:28 +0000
Message-ID: <230660.c1538220199@nixpkgs.nixlore.dev>
In-Reply-To: <230660@nixpkgs.nixlore.dev>
References: <230660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230660#issuecomment-1538220199
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applications from Nixpkgs that use OpenGL / Vulkan are [known-broken on non-NixOS](https://github.com/NixOS/nixpkgs/issues/9415). Have you tried [nixGL](https://github.com/guibou/nixGL)?

> `glxgears` (from `apt`) works without a problem

Have you checked the one from Nixpkgs? Package would be `glxinfo` or `mesa-demos`.
