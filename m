From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Sun, 18 Oct 2020 21:15:35 +0000
Message-ID: <90152.c711424697@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-711424697
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems related to #98942.
> 
> I see the exact same error when running anything with `__GLX_VENDOR_LIBRARY_NAME=nvidia` on Wayland. I get a slightly different error on X but still doesn't work.

As far as i know, it is not possible to use PRIME offload in Wayland, so much so that in the official documentation it mentions the X and the patches necessary for its operation.

Doc: http://download.nvidia.com/XFree86/Linux-x86_64/435.17/README/primerenderoffload.html
