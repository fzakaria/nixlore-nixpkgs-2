From: "fabianhauser" <fabianhauser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 16:12:46 +0000
Message-ID: <90051.rc438246245@nixpkgs.nixlore.dev>
In-Reply-To: <90051.rc438156375@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.rc438156375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438246245
X-GitHub-Login: fabianhauser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19996,6 +19996,8 @@ in
>  
>    hakuneko = callPackage ../tools/misc/hakuneko { };
>  
> +  hamster-time-tracker = callPackage ../applications/misc/hamster-time-tracker { };

Fixed with abe3f94c60ea735bf33460c582aa1d726291caa8
