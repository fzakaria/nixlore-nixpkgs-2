From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: 1.26.0 -> 1.27.0
Date: Fri, 15 Sep 2023 08:46:33 +0000
Message-ID: <254728.rc1326997694@nixpkgs.nixlore.dev>
In-Reply-To: <254728.rc1323047184@nixpkgs.nixlore.dev>
References: <254728@nixpkgs.nixlore.dev> <254728.rc1323047184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254728#discussion_r1326997694
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/default.nix b/pkgs/applications/networking/deck/default.nix
> @@ -3,13 +3,13 @@ let
>    short_hash = "63b9742";

In the meantime, `short_hash` can be retrieved and stored in `fetchFromGitHub`, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/fastly/default.nix.
