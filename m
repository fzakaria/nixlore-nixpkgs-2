From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `nixpkgs-formatter` as nix flake formatter.
Date: Thu, 02 Feb 2023 16:34:22 +0000
Message-ID: <214206.rc1094780795@nixpkgs.nixlore.dev>
In-Reply-To: <214206.patch.295504c93273@nixpkgs.nixlore.dev>
References: <214206@nixpkgs.nixlore.dev> <214206.patch.295504c93273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214206#discussion_r1094780795
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -36,6 +47,7 @@
>        });
>  
>        checks.x86_64-linux.tarball = jobs.tarball;
> +      formatter.x86_64-linux = legacyPackages.x86_64-linux.nixpkgs-fmt;

you can use `self` instead of having to move `legacyPackages`
