From: "8-bit-fox" <8-bit-fox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: init at 0.3.0
Date: Thu, 01 Jun 2023 11:49:51 +0000
Message-ID: <234428.rc1213032394@nixpkgs.nixlore.dev>
In-Reply-To: <234428.rc1212914233@nixpkgs.nixlore.dev>
References: <234428@nixpkgs.nixlore.dev> <234428.rc1212914233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234428#discussion_r1213032394
X-GitHub-Login: 8-bit-fox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40728,4 +40728,6 @@ with pkgs;
>    reindeer = callPackage ../development/tools/reindeer { };
>  
>    charasay = callPackage ../tools/misc/charasay { };
> +
> +  please-cli = callPackage ../applications/misc/please-cli { };

Ain't that a little late for that? Scrolling through the last 1000 lines and the first 2000 lines I could only see local ordering (within 100 loc) which, in a file of about 41000 loc is about the same as random order.

As I cannot find a significantly better place than the current one, I will leave it there. If you prefer otherwise, please reference a better place.
