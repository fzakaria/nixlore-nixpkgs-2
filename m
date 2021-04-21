From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.cve-bin-tool: init at unstable-2021-04-15
Date: Wed, 21 Apr 2021 00:48:04 +0000
Message-ID: <119993.rc617127065@nixpkgs.nixlore.dev>
In-Reply-To: <119993.patch.d65a903bc745@nixpkgs.nixlore.dev>
References: <119993@nixpkgs.nixlore.dev> <119993.patch.d65a903bc745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119993#discussion_r617127065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rpmfile/default.nix b/pkgs/development/python-modules/rpmfile/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  meta = with lib; {
> +    description = "Read rpm archive files";
> +    homepage = "https://github.com/srossross/rpmfile";
> +    license = licenses.mit;
> +    maintainers = teams.determinatesystems.members;
> +  };
> +}
> +

One final new line to much.
