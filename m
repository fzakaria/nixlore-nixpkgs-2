From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Thu, 20 Jul 2023 20:38:21 +0000
Message-ID: <242695.rc1269938481@nixpkgs.nixlore.dev>
In-Reply-To: <242695.rc1268278467@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.rc1268278467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1269938481
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -336,6 +336,34 @@ in /* No rec! Add dependencies on this file at the top. */ {
>                ${subpathInvalidReason path}''
>        ) 0 subpaths;
>  
> +  /* Split a subpath into its path component strings.

I now added a link to `subpath.isValid`, which after the above PR is merged will contain a definition for it. This PR is not dependent on that PR however.
