From: "nielsegberts" <nielsegberts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filebrowser: init at 2.23.0
Date: Mon, 05 Jun 2023 09:57:07 +0000
Message-ID: <234506.rc1217830658@nixpkgs.nixlore.dev>
In-Reply-To: <234506.rc1214637051@nixpkgs.nixlore.dev>
References: <234506@nixpkgs.nixlore.dev> <234506.rc1214637051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234506#discussion_r1217830658
X-GitHub-Login: nielsegberts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/filebrowser/default.nix b/pkgs/applications/networking/filebrowser/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    pname = "filebrowser-frontend";
> +    version = "2.23.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "filebrowser";
> +      repo = "filebrowser";
> +      rev = "v${version}";
> +      sha256 = "sha256-xhBIJcEtxDdMXSgQtLAV0UWzPtrvKEil0WV76K5ycBc=";

Thanks for the review, done
