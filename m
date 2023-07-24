From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Mon, 24 Jul 2023 23:02:49 +0000
Message-ID: <241537.rc1272839459@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1272829799@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1272829799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1272839459
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentsne/default.nix b/pkgs/development/python-modules/opentsne/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    doCheck = false;
> +
> +    passthru = {
> +      updateScript = nix-update-script {};
> +      tests.pytest = self.overridePythonAttrs (_: {
> +        format = "other";
> +
> +        prePatch = "rm openTSNE -rf";

done
