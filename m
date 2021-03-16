From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfslicer: init at 1.8.8
Date: Tue, 16 Mar 2021 08:08:46 +0000
Message-ID: <115627.rc594939560@nixpkgs.nixlore.dev>
In-Reply-To: <115627.rc590828838@nixpkgs.nixlore.dev>
References: <115627@nixpkgs.nixlore.dev> <115627.rc590828838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115627#discussion_r594939560
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfslicer/default.nix b/pkgs/applications/misc/pdfslicer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "pdfslicer";
> +  version = "1.8.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "junrrein";
> +    repo = "pdfslicer";
> +    rev = "v${version}";
> +    fetchSubmodules = true;

I want to try doing that, but I won't have time for a while.
