From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cyclonedx-python: init at 0.4.3
Date: Wed, 21 Apr 2021 00:32:47 +0000
Message-ID: <120002.rc617122454@nixpkgs.nixlore.dev>
In-Reply-To: <120002.patch.3d79d05e5dd0@nixpkgs.nixlore.dev>
References: <120002@nixpkgs.nixlore.dev> <120002.patch.3d79d05e5dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120002#discussion_r617122454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cyclonedx-python/default.nix b/pkgs/tools/misc/cyclonedx-python/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  meta = with lib; {
> +    description = "Creates CycloneDX Software Bill of Materials (SBOM) from Python projects";
> +    homepage = "https://github.com/CycloneDX/cyclonedx-python";
> +    license = licenses.asl20;
> +    maintainers = teams.determinatesystems.members;
> +  };
> +}
> +

One final new line to much.
