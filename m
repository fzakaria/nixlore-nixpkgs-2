From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.pyjwt: 2.0.1 -> 2.1.0
Date: Thu, 06 May 2021 16:39:28 +0000
Message-ID: <121891.rc627594851@nixpkgs.nixlore.dev>
In-Reply-To: <121891.patch.28b5164fca61@nixpkgs.nixlore.dev>
References: <121891@nixpkgs.nixlore.dev> <121891.patch.28b5164fca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121891#discussion_r627594851
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -10,7 +11,6 @@
>  , idna
>  , ijson
>  , isPy3k

This argument (`isPy3k`) is unused.
