From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdownloader2: init at 2.0
Date: Wed, 08 Sep 2021 00:30:49 +0000
Message-ID: <136998.rc703938560@nixpkgs.nixlore.dev>
In-Reply-To: <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
References: <136998@nixpkgs.nixlore.dev> <136998.patch.7d075d3b7df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136998#discussion_r703938560
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25471,6 +25471,8 @@ with pkgs;
>  
>    dupd = callPackage ../tools/misc/dupd { };
>  
> +  jdownloader2 = callPackage ../applications/networking/jdownloader2 {};

Nit: one more space here will be nice.

```suggestion
  jdownloader2 = callPackage ../applications/networking/jdownloader2 { };
```
