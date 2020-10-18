From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sun, 18 Oct 2020 13:23:22 +0000
Message-ID: <90152.c711167591@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-711167591
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems related to https://github.com/NixOS/nixpkgs/issues/98942.

I see the exact same error when running anything with `__GLX_VENDOR_LIBRARY_NAME=nvidia` on Wayland. I get a slightly different error on X but still doesn't work.
