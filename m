From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Thu, 09 Feb 2023 09:28:44 +0000
Message-ID: <194345.rc1101187588@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc1099475491@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc1099475491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r1101187588
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
> @@ -0,0 +1,49 @@
> [...]
> +
> +```shellSession
> +nix-build -E 'with import <nixpkgs> {}; mkBinaryCache { rootPaths = [hello]; }'
> +```
> +
> +```shellSession
> +/nix/store/cc0562q828rnjqjyfj23d5q162gb424g-binary-cache
> +```

Rendering doesn't matter, semantics do, and rendering is based on semantics. I agree with fencing, but it should be `plain` or whatever is suitable. 

Also CSS can pick up on that order of input and output and display the them in distinguished style.
