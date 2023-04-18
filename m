From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Tue, 18 Apr 2023 16:00:02 +0000
Message-ID: <225258.rc1170259671@nixpkgs.nixlore.dev>
In-Reply-To: <225258.rc1161180784@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev> <225258.rc1161180784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#discussion_r1170259671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +        securely sync secrets and configs across your team, devices, and infrastructure
> +      '';
> +      mainProgram = "infisical";
> +      homepage = "https://infisical.com/";
> +      downloadPage = "https://github.com/Infisical/infisical/releases/";
> +      license = licenses.mit;
> +      maintainers = [ maintainers.ivanmoreau ];
> +      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" "aarch64-linux" ];

hmm, yeah, you're right
