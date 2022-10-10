From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Mon, 10 Oct 2022 03:52:12 +0000
Message-ID: <194942.rc990898448@nixpkgs.nixlore.dev>
In-Reply-To: <194942.rc990846040@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.rc990846040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r990898448
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +
> +      homepage = "https://github.com/balena-io/balena-cli";
> +      changelog = "https://github.com/balena-io/balena-cli/blob/v${version}/CHANGELOG.md";
> +
> +      license = licenses.asl20;
> +      maintainers = [ maintainers.kalebpace ];
> +      platforms = platforms.all;

Thanks for catching this
