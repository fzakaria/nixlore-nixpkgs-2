From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yo: use buildNpmPackage
Date: Mon, 21 Aug 2023 10:26:30 +0000
Message-ID: <250462.rc1299923549@nixpkgs.nixlore.dev>
In-Reply-To: <250462.patch.30f1543fe7db@nixpkgs.nixlore.dev>
References: <250462@nixpkgs.nixlore.dev> <250462.patch.30f1543fe7db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250462#discussion_r1299923549
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yo/default.nix b/pkgs/development/tools/yo/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  dontNpmBuild = true;
> +
> +  meta = {
> +    description = "CLI tool for running Yeoman generators";
> +    homepage = "https://github.com/yeoman/yo";
> +    license = lib.licenses.bsd2;
> +    mainProgram = "yo";
> +    maintainers = with lib.maintainers; [ ma27 ];

fwiw I haven't used this in a long time and if the old subsystem had maintainer fields, I would've removed myself from there a while ago already. I'm not sure if that tool is still relevant (i.e. whether or not we want to keep this), but please don't list me as maintainer here.
