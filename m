From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.glab: init at 1.11.1
Date: Sat, 28 Nov 2020 16:14:39 +0000
Message-ID: <105044.rc532056464@nixpkgs.nixlore.dev>
In-Reply-To: <105044.rc531169639@nixpkgs.nixlore.dev>
References: <105044@nixpkgs.nixlore.dev> <105044.rc531169639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105044#discussion_r532056464
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/glab/default.nix b/pkgs/applications/version-management/git-and-tools/glab/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "mmrTuldU2WDe9t2nC3DYfqwb28uh6qjAaaveR221mjw=";
> +  };
> +
> +  vendorSha256 = "B4RKcKUTdGkonsKhL7NIKzVpZq6XD6cMMWed4wr/Moc=";
> +  runVend = true;
> +
> +  doCheck = false;

Done.
