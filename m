From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Thu, 03 Mar 2022 07:26:45 +0000
Message-ID: <162007.rc818379032@nixpkgs.nixlore.dev>
In-Reply-To: <162007.rc818235508@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.rc818235508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r818379032
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.2.1";
> +
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "papojari";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-1bgk4HxWdefhNFeEQrg9Jvj3aMvzFfIJl+eYK/AgX5g=";

What is that sha256 tho? It doesn't look like a git commit hash. I couldn't find the documentation for `fetchFromGitea`. Also building the package didn't fail for me.
