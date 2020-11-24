From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] introduce patch(.diff) to slstatus and dmenu
Date: Tue, 24 Nov 2020 13:50:49 +0000
Message-ID: <102559.rc529559118@nixpkgs.nixlore.dev>
In-Reply-To: <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
References: <102559@nixpkgs.nixlore.dev> <102559.patch.3e321a2d9a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102559#discussion_r529559118
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7165,6 +7165,7 @@ in
>    slsnif = callPackage ../tools/misc/slsnif { };
>  
>    slstatus = callPackage ../applications/misc/slstatus {
> +    patches = config.slstatus.patches or [];

Looks good to me.
