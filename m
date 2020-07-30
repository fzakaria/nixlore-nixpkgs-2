From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 30 Jul 2020 21:00:10 +0000
Message-ID: <92814.rc463268318@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r463268318
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26753,6 +26755,8 @@ in
>    dart_stable = dart.override { version = "2.7.2"; };
>    dart_dev = dart.override    { version = "2.9.0-4.0.dev"; };
>  
> +  buildDartPackage = callPackage ../build-support/dart/default.nix { };

default.nix is the... well... default
```suggestion
  buildDartPackage = callPackage ../build-support/dart { };
```
