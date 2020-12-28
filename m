From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:04:59 +0000
Message-ID: <107836.rc549501085@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.a3c72e4d7de5@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.a3c72e4d7de5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549501085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pure-maps/default.nix b/pkgs/applications/misc/pure-maps/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "pure-maps";
> +  version = "2.2.0";
> +  src = fetchFromGitHub {
> +    owner = "rinigus";
> +    repo = "pure-maps";
> +    rev = version;
> +    sha256 = "0xcrjzxnm3zx12ffb8yy87qa6iqga2h6ca6gi05q9xp5p6zg16j0";
> +    fetchSubmodules = true;

if we propagate gpxpy do we need to fetch the submodules?
