From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Fri, 16 Dec 2022 07:43:00 +0000
Message-ID: <205351.rc1050453250@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044819088@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044819088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1050453250
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -0,0 +1,69 @@
> +{ config

Could you also please add a code comment somewhere in this file with a copy of this explanation or with a link to your comment above? It's a great explanation and so I'd really like for it to be discoverable/persist beyond this PR review
