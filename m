From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zf: init at 0.8.0
Date: Wed, 22 Mar 2023 22:24:55 +0000
Message-ID: <222580.rc1145469335@nixpkgs.nixlore.dev>
In-Reply-To: <222580.rc1145371202@nixpkgs.nixlore.dev>
References: <222580@nixpkgs.nixlore.dev> <222580.rc1145371202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222580#discussion_r1145469335
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion {package = zf;};
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/natecraddock/zf";
> +    description = "A commandline fuzzy finder that prioritizes matches on filenames";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

right, this was copied over from the other PR. I'm just going to drop the platforms for now instead.
