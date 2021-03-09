From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfslicer: init at 1.8.8
Date: Tue, 09 Mar 2021 23:38:49 +0000
Message-ID: <115627.rc590828838@nixpkgs.nixlore.dev>
In-Reply-To: <115627.patch.82136ed57fda@nixpkgs.nixlore.dev>
References: <115627@nixpkgs.nixlore.dev> <115627.patch.82136ed57fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115627#discussion_r590828838
X-GitHub-Login: SuperSandro2000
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

Can we unvendor the dependencies? The vendored ones are quite old.
