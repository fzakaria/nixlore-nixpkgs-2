From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Aarch64 darwin eval
Date: Wed, 02 Jun 2021 02:48:46 +0000
Message-ID: <125184.rc643613605@nixpkgs.nixlore.dev>
In-Reply-To: <125184.r673738977@nixpkgs.nixlore.dev>
References: <125184@nixpkgs.nixlore.dev> <125184.r673738977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184#discussion_r643613605
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/frameworks.nix
> @@ -168,6 +169,7 @@
>    SoundAnalysis                    = {};
>    Speech                           = {};
>    SpriteKit                        = {};
> +  SkyLight                         = {};

`SkyLight` is not a public framework, this should go in `private-frameworks.nix`.
