From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 13 Jul 2023 20:19:29 +0000
Message-ID: <237439.rc1263017238@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1263017238
X-GitHub-Login: roberth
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

What is this `@`?
