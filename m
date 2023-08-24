From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Thu, 24 Aug 2023 09:44:51 +0000
Message-ID: <237439.rc1304078354@nixpkgs.nixlore.dev>
In-Reply-To: <237439.rc1303812940@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev> <237439.rc1303812940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#discussion_r1304078354
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/by-name/check-references/README.md b/pkgs/test/by-name/check-references/README.md
> @@ -0,0 +1,3 @@
> +Usage: nix-reference-check [FILES]
> +
> +Checks that all given Nix files don't transitively and statically refer to files outside their own directory

Oh yeah that's a good point. I'm not sure to what extent these exact semantics should be specified though. It's not really important for contributors to know the exact rules, and if they're interested, they could check the code or try it out. And I'd hope that reviewers catch people doing such workarounds.
