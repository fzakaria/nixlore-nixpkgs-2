From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfslicer: init at 1.8.8
Date: Wed, 17 Mar 2021 12:26:50 +0000
Message-ID: <115627.rc595968006@nixpkgs.nixlore.dev>
In-Reply-To: <115627.rc590828838@nixpkgs.nixlore.dev>
References: <115627@nixpkgs.nixlore.dev> <115627.rc590828838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115627#discussion_r595968006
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

I tried this over at https://github.com/NixOS/nixpkgs/pull/116617.
