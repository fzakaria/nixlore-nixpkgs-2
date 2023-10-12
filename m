From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Thu, 12 Oct 2023 16:50:39 +0000
Message-ID: <259753.rc1357111038@nixpkgs.nixlore.dev>
In-Reply-To: <259753@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1357111038
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -91,6 +91,8 @@
>  
>  - [ZITADEL](https://zitadel.com), a turnkey identity and access management platform. Available as [services.zitadel](#opt-services.zitadel.enable).
>  
> +- [OneDriver](https://github.com/jstaf/onedriver), a network filesystem that gives your computer direct access to your files on Microsoft OneDrive.
> +

I'm not sure a release-notes entry is necessary if you're only adding a package.

But it might be useful to add a module - there is one for [onedrive](https://github.com/MrcJkb/nixpkgs/blob/4362b0fb22b54b1cb15c2d34a39f9ff5b5d708dd/nixos/modules/services/networking/onedrive.nix#L43).
