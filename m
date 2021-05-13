From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.random2: fix build
Date: Thu, 13 May 2021 16:58:51 +0000
Message-ID: <122358.rc631959719@nixpkgs.nixlore.dev>
In-Reply-To: <122358.patch.1e36af2854da@nixpkgs.nixlore.dev>
References: <122358@nixpkgs.nixlore.dev> <122358.patch.1e36af2854da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122358#discussion_r631959719
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/random2/default.nix b/pkgs/development/python-modules/random2/default.nix
> @@ -15,6 +16,13 @@ buildPythonPackage rec {
>      sha256 = "34ad30aac341039872401595df9ab2c9dc36d0b7c077db1cea9ade430ed1c007";
>    };
>  
> +  patches = [

Do you mind adding a comment as to why this patch is necessary? otherwise LGTM
