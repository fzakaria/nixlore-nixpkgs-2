From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: lib/flake
Date: Tue, 20 Apr 2021 18:36:29 +0000
Message-ID: <119967.rc616943520@nixpkgs.nixlore.dev>
In-Reply-To: <119967.patch.2cd41fb43257@nixpkgs.nixlore.dev>
References: <119967@nixpkgs.nixlore.dev> <119967.patch.2cd41fb43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119967#discussion_r616943520
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake.nix b/lib/flake.nix
> @@ -0,0 +1,5 @@
> +{
> +  description = "Nixpkgs lib, a zero-dependency extension to the builtin library.";

Let's just use the wording in `./lib/default.nix`.
```suggestion
  description = "Library of low-level helper functions for nix expressions.";
```
