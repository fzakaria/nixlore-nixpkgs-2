From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlc: init at 1.11
Date: Wed, 19 May 2021 21:26:04 +0000
Message-ID: <123613.rc635595438@nixpkgs.nixlore.dev>
In-Reply-To: <123613@nixpkgs.nixlore.dev>
References: <123613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123613#discussion_r635595438
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8707,6 +8707,8 @@ in {
>  
>    winsspi = callPackage ../development/python-modules/winsspi { };
>  
> +  wlc = callPackage ../tools/misc/wlc { };
> +

if it's only meant to be a cli application. I would rather not add it as a python module.
```suggestion
```
