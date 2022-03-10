From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python39Packages.oci: 2.56.0 -> 2.60.0, oci-cli: 3.5.0 -> 3.6.0, lexicon: 3.9.0 -> 3.9.4
Date: Thu, 10 Mar 2022 23:18:24 +0000
Message-ID: <163010.rc824255993@nixpkgs.nixlore.dev>
In-Reply-To: <163010.patch.6c8c7176bd1a@nixpkgs.nixlore.dev>
References: <163010@nixpkgs.nixlore.dev> <163010.patch.6c8c7176bd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163010#discussion_r824255993
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
> @@ -1,44 +1,38 @@
>  { lib
> -, python3
> +, buildPythonApplication

Change not needed -> https://github.com/NixOS/nixpkgs/pull/163010/files#r824255580
