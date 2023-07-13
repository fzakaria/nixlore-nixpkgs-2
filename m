From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 22:26:15 +0000
Message-ID: <237439.rc1263104578@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1263017238@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1263017238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263104578
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/named-hierarchy/default.nix b/pkgs/test/named-hierarchy/default.nix
> @@ -0,0 +1,184 @@
> [...]
> +  /*
> +  Directory structure:
> +
> +  pkgs/by-name
> +  - bar
> +    - bar (regular)
> +  - fo
> +    - @

This code in this file is still a bit drafty, but this is an example of an invalid package directory/attribute name. I will clean this code up
