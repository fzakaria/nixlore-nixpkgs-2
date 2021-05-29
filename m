From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mjolnir: init at v0.1.17
Date: Sat, 29 May 2021 16:04:21 +0000
Message-ID: <124855.rc641955000@nixpkgs.nixlore.dev>
In-Reply-To: <124855.patch.91260c4b9c16@nixpkgs.nixlore.dev>
References: <124855@nixpkgs.nixlore.dev> <124855.patch.91260c4b9c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124855#discussion_r641955000
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mjolnir/default.nix b/pkgs/servers/mjolnir/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    nodeAppDir = "libexec/${pname}/deps/${pname}";
> +  };
> +
> +  meta = {
> +    description = "A moderation tool for Matrix.";
> +    homepage = "https://github.com/matrix-org/mjolnir";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ sumnerevans ];

Should the Matrix team be added to this list? If so, should I add myself to that team?
