From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] husky: init at 8.0.3
Date: Mon, 15 May 2023 13:36:49 +0000
Message-ID: <230346.rc1193850397@nixpkgs.nixlore.dev>
In-Reply-To: <230346.rc1186755370@nixpkgs.nixlore.dev>
References: <230346@nixpkgs.nixlore.dev> <230346.rc1186755370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230346#discussion_r1193850397
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/husky/default.nix b/pkgs/tools/misc/husky/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-KoF2+vikgFyCGjfKeaqkC720UVMuvCIn9ApDPKbudsA=";
> +  };
> +
> +  npmDepsHash = "sha256-u1dndTKvInobva+71yI2vPiwrW9vqzAJ2sDAqT9YJsg=";
> +
> +  meta = with lib; {
> +    description = "Git hooks made easy woof";

Some have already found their way into nixpkgs:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/text/mdbook-emojicodes/default.nix#L26
https://search.nixos.org/packages?channel=unstable&show=mdbook-emojicodes&from=0&size=50&sort=relevance&type=packages

Is there actually a good reason not to have them, especially in cases where the description comes from upstream itself?
