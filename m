From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Fix some more issues on staging-next related to Python bootstrap changes
Date: Fri, 25 Aug 2023 00:18:32 +0000
Message-ID: <251240.rc1304991025@nixpkgs.nixlore.dev>
In-Reply-To: <251240.rc1304957136@nixpkgs.nixlore.dev>
References: <251240@nixpkgs.nixlore.dev> <251240.rc1304957136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251240#discussion_r1304991025
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
> @@ -46,6 +56,8 @@ buildPythonPackage rec {
>      pysmb
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

Sounds good, I added a comment.
