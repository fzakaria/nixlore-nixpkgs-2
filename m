From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Mon, 20 Jul 2020 15:25:17 +0000
Message-ID: <93480.rc457491728@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457491728
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    sha256 = "076sfbb3p5zligz0r9rdzy2bhcl2agjvwpi8iw9p118j56ni4941";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  subPackages = [ "." ];
> +
> + # modSha256 = "1f585ql8qj8jryrv4bx7hdisssfspk3axx5qp0crfd57p893w5qh";

Remove.
