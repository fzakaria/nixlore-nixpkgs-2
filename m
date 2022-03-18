From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.11] python38: 3.8.12 -> 3.8.13; python37: 3.7.12 -> 3.7.13
Date: Fri, 18 Mar 2022 10:30:26 +0000
Message-ID: <164540.rc829875086@nixpkgs.nixlore.dev>
In-Reply-To: <164540.rc829600768@nixpkgs.nixlore.dev>
References: <164540@nixpkgs.nixlore.dev> <164540.rc829600768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164540#discussion_r829875086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -119,15 +119,6 @@ with pkgs;
> [...]
> -      sourceVersion = {
> -        major = "3";
> -        minor = "8";
> -        patch = "12";
> -        suffix = "";
> -      };
> -      sha256 = "1si8hw2xpagh4iji89zdx69p3dv5mjqwwbx2x2sl6lrp41jaglxi";
> -    };

They are referenced in the same file. The reason the source details were split into separate sets is for the minimal build for bootstrapping.
