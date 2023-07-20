From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Thu, 20 Jul 2023 20:37:05 +0000
Message-ID: <242695.rc1269937482@nixpkgs.nixlore.dev>
In-Reply-To: <242695.patch.407db583c542@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.patch.407db583c542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1269937482
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/README.md b/lib/path/README.md
> @@ -187,6 +187,27 @@ Decision: All functions remove trailing slashes in their results.
> 
> +### Prefer returning subpaths over components
> +[subpath-preference]: #prefer-returning-subpaths-over-components

Here's why this was added: https://github.com/NixOS/nixpkgs/pull/244358#discussion_r1268595145
