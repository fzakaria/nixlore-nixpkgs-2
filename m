From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-python: init at 0.4.3
Date: Wed, 21 Apr 2021 00:32:14 +0000
Message-ID: <120002.rc617122289@nixpkgs.nixlore.dev>
In-Reply-To: <120002.patch.e8203228e6e1@nixpkgs.nixlore.dev>
References: <120002@nixpkgs.nixlore.dev> <120002.patch.e8203228e6e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120002#discussion_r617122289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requirements-parser/default.nix b/pkgs/development/python-modules/requirements-parser/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  meta = with lib; {
> +    description = "A Pip requirements file parser";
> +    homepage = "https://github.com/davidfischer/requirements-parser";
> +    license = licenses.bsd2;
> +    maintainers = teams.determinatesystems.members;
> +  };
> +}
> +

One final new line to much.
