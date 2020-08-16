From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rargs: init at 0.3.0
Date: Sun, 16 Aug 2020 03:10:05 +0000
Message-ID: <95509.rc471058540@nixpkgs.nixlore.dev>
In-Reply-To: <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
References: <95509@nixpkgs.nixlore.dev> <95509.patch.03c83e830fb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95509#discussion_r471058540
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26675,6 +26675,9 @@ in
>  
>    py-wmi-client = callPackage ../tools/networking/py-wmi-client { };
>  
> +  rargs = callPackage ../tools/misc/rargs { };
> +
> +

NIT: extra newline
```suggestion
```
