From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.ihatemoney: 4.2 -> 5.1.1
Date: Sun, 24 Oct 2021 14:21:42 +0000
Message-ID: <142743.rc735126055@nixpkgs.nixlore.dev>
In-Reply-To: <142743.patch.e28414b63dd4@nixpkgs.nixlore.dev>
References: <142743@nixpkgs.nixlore.dev> <142743.patch.e28414b63dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142743#discussion_r735126055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ihatemoney/default.nix b/pkgs/development/python-modules/ihatemoney/default.nix
> @@ -70,43 +61,20 @@ in
> [...]
> -  patches = [
> -    # fix migration on postgresql
> -    # remove on next release
> -    (fetchpatch {
> -      url = "https://github.com/spiral-project/ihatemoney/commit/6129191b26784b895e203fa3eafb89cee7d88b71.patch";
> -      sha256 = "0yc24gsih9x3pnh2mhj4v5i71x02dq93a9jd2r8b1limhcl4p1sw";
> -    })
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
