From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nimlsp: init at 0.2.4
Date: Fri, 23 Oct 2020 08:22:39 +0000
Message-ID: <99474.rc510717211@nixpkgs.nixlore.dev>
In-Reply-To: <99474.rc510710703@nixpkgs.nixlore.dev>
References: <99474@nixpkgs.nixlore.dev> <99474.rc510710703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99474#discussion_r510717211
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nimlsp/default.nix b/pkgs/development/tools/misc/nimlsp/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  jsonschema = fetchFromGitHub {
> +    owner = "PMunch";
> +    repo = "jsonschema";
> +    rev = "7b41c03e3e1a487d5a8f6b940ca8e764dc2cbabf";
> +    sha256 = "1js64jqd854yjladxvnylij4rsz7212k31ks541pqrdzm6hpblbz";
> +  };
> +
> +  nim-src = fetchFromGitHub {

Yea, this could be expressed as `nim-src = nim.src;`.
