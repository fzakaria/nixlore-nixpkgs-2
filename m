From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/javascript: advise to create less yarn.nix files
Date: Fri, 29 Jul 2022 13:29:23 +0000
Message-ID: <182702.rc933267132@nixpkgs.nixlore.dev>
In-Reply-To: <182702.rc932704314@nixpkgs.nixlore.dev>
References: <182702@nixpkgs.nixlore.dev> <182702.rc932704314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182702#discussion_r933267132
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -180,18 +180,25 @@ See `node2nix` [docs](https://github.com/svanderburg/node2nix) for more info.
>  
>  #### Preparation {#javascript-yarn2nix-preparation}
>  
> -You will need at least a yarn.lock and yarn.nix file.
> +You will need at least a yarn.lock file. If upstream does not have one you need to generate it and copy it into nixpkgs.

> What do you mean by copying into nixpkgs?

vendor the file.

> I would not know what exactly to do here if I had to follow these instructions.

Yeah but I don't really want to fully rework it right now. Just want to remove the wrong parts.
