From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github-to-sqlite: init at 2.8.2
Date: Fri, 11 Jun 2021 16:49:24 +0000
Message-ID: <126563.rc650133150@nixpkgs.nixlore.dev>
In-Reply-To: <126563.rc649790935@nixpkgs.nixlore.dev>
References: <126563@nixpkgs.nixlore.dev> <126563.rc649790935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126563#discussion_r650133150
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/github-to-sqlite/default.nix b/pkgs/development/python-modules/github-to-sqlite/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  meta = with lib; {
> +    description = "Save data from GitHub to a SQLite database";
> +    homepage = "https://github.com/dogsheep/github-to-sqlite";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ sarcasticadmin ];
> +  };
> +
> +}

@SuperSandro2000 thanks for the correction! Sorry I forgot to `nixpkg-fmt`
