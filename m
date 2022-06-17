From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] awscli2: 2.5.6 -> 2.7.3
Date: Fri, 17 Jun 2022 01:11:03 +0000
Message-ID: <177949.rc899674752@nixpkgs.nixlore.dev>
In-Reply-To: <177949.patch.9fcfafaef4c4@nixpkgs.nixlore.dev>
References: <177949@nixpkgs.nixlore.dev> <177949.patch.9fcfafaef4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177949#discussion_r899674752
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -29,13 +29,13 @@ let
>  in
>  with py.pkgs; buildPythonApplication rec {
>    pname = "awscli2";
> -  version = "2.5.6"; # N.B: if you change this, check if overrides are still up-to-date
> +  version = "2.7.3"; # N.B: if you change this, check if overrides are still up-to-date

Doh, forgot to backport it.

This was the same reason I bumped it on master.

Give me a few minutes, and we can make a single backport with the 2.7.8 release.
