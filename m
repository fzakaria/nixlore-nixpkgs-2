From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmongocrypt: init, n8n: update
Date: Fri, 28 Apr 2023 19:27:14 +0000
Message-ID: <228753.rc1180746502@nixpkgs.nixlore.dev>
In-Reply-To: <228753.rc1180745675@nixpkgs.nixlore.dev>
References: <228753@nixpkgs.nixlore.dev> <228753.rc1180745675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228753#discussion_r1180746502
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmongocrypt/default.nix b/pkgs/development/libraries/libmongocrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "mongodb";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

I'm kinda hoping it just gets upstreamed and we can drop this entirely, but we'll see.
