From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: go-modules -> goModules
Date: Tue, 11 Jul 2023 20:23:45 +0000
Message-ID: <242905.rc1260242275@nixpkgs.nixlore.dev>
In-Reply-To: <242905.patch.1c29673fcce3@nixpkgs.nixlore.dev>
References: <242905@nixpkgs.nixlore.dev> <242905.patch.1c29673fcce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242905#discussion_r1260242275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -96,6 +96,8 @@
>  
>  - DocBook option documentation is no longer supported, all module documentation now uses markdown.
>  
> +- `go-modules` attrs have been renamed to `goModules`.

That this is in the context of buildGoModule is missing.
