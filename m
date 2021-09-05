From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Sun, 05 Sep 2021 01:59:20 +0000
Message-ID: <134816.rc702351398@nixpkgs.nixlore.dev>
In-Reply-To: <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r702351398
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4203,6 +4203,8 @@ in {
>  
>    line_profiler = callPackage ../development/python-modules/line_profiler { };
>  
> +  linkedin-messaging = callPackage ../development/python-modules/linkedin-messaging/default.nix { };

```suggestion
  linkedin-messaging = callPackage ../development/python-modules/linkedin-messaging { };
```
