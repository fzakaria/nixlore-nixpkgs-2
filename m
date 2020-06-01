From: "maksbotan" <maksbotan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracy: init at 0.6.3
Date: Mon, 01 Jun 2020 12:47:26 +0000
Message-ID: <89292.rc433213208@nixpkgs.nixlore.dev>
In-Reply-To: <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
References: <89292@nixpkgs.nixlore.dev> <89292.patch.59eaa4a590e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89292#discussion_r433213208
X-GitHub-Login: maksbotan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tracy/default.nix b/pkgs/development/tools/tracy/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/bin
> +    cp ./profiler/build/unix/Tracy-release $out/bin/Tracy
> +    cp ./import-chrome/build/unix/import-chrome-release $out/bin/import-chrome
> +  '';
> +
> +
> +  src = fetchFromGitHub {
> +    owner    = "wolfpld";

Strange looking spaces :)
