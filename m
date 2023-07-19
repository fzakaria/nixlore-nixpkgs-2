From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Wed, 19 Jul 2023 15:49:50 +0000
Message-ID: <242695.rc1268278467@nixpkgs.nixlore.dev>
In-Reply-To: <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.patch.4e14f5fee6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1268278467
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,34 @@ in /* No rec! Add dependencies on this file at the top. */ {
>                ${subpathInvalidReason path}''
>        ) 0 subpaths;
>  
> +  /* Split a subpath into its path component strings.

Here _subpath_ should also be a link to a definition, but I'll merge this so you can do it in the other PR where I said the same.
