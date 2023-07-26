From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wttrbar: init at 0.3.2
Date: Wed, 26 Jul 2023 16:01:00 +0000
Message-ID: <245546.rc1275188336@nixpkgs.nixlore.dev>
In-Reply-To: <245546.patch.9f8b5828509c@nixpkgs.nixlore.dev>
References: <245546@nixpkgs.nixlore.dev> <245546.patch.9f8b5828509c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245546#discussion_r1275188336
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41590,4 +41590,6 @@ with pkgs;
>    waylyrics = callPackage ../applications/audio/waylyrics { };
>  
>    gitrs = callPackage ../tools/misc/gitrs { };
> +
> +  wttrbar = callPackage ../applications/misc/wttrbar { };

```suggestion
  wttrbar = callPackage ../applications/misc/wttrbar { };

```
