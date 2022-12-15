From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: Introduce types.unconditional
Date: Thu, 15 Dec 2022 23:19:45 +0000
Message-ID: <160491.rc1050229933@nixpkgs.nixlore.dev>
In-Reply-To: <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
References: <160491@nixpkgs.nixlore.dev> <160491.patch.c66b032a53d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160491#discussion_r1050229933
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -151,9 +151,12 @@ rec {
>        # issue deprecation warnings recursively. Can also be used to reuse
>        # nested types
>        nestedTypes ? {}
> +      # Whether `mkIf` assignments can cause the definiton to be optional in
> +      # the parent option. If `processed` is false, this is implicitly false too

`processed` does not seem to have survived, whatever it was
