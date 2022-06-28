From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pythran: 0.9.12 -> 0.11.0
Date: Tue, 28 Jun 2022 17:25:50 +0000
Message-ID: <179421.rc908761675@nixpkgs.nixlore.dev>
In-Reply-To: <179421.patch.261055164319@nixpkgs.nixlore.dev>
References: <179421@nixpkgs.nixlore.dev> <179421.patch.261055164319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179421#discussion_r908761675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythran/0001-hardcode-path-to-libgomp.patch b/pkgs/development/python-modules/pythran/0001-hardcode-path-to-libgomp.patch
> @@ -1,64 +1,91 @@
> [...]
> +Date: Tue, 28 Jun 2022 10:14:12 +0300
>  Subject: [PATCH] hardcode path to libgomp
> 
>  ---
> - omp/__init__.py | 40 ++++------------------------------------
> - 1 file changed, 4 insertions(+), 36 deletions(-)
> + omp/__init__.py | 68 ++-----------------------------------------------
> + 1 file changed, 2 insertions(+), 66 deletions(-)

We don't need this. We can just export git diff which reduces the update noise.
