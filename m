From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: init at unstable-2022-08-08
Date: Wed, 16 Aug 2023 11:37:30 +0000
Message-ID: <248478.rc1295764119@nixpkgs.nixlore.dev>
In-Reply-To: <248478.rc1294861060@nixpkgs.nixlore.dev>
References: <248478@nixpkgs.nixlore.dev> <248478.rc1294861060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248478#discussion_r1295764119
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "svenssonaxel";
> +    repo = "pdf-sign";
> +    rev = "98742c6b12ebe2ca3ba375c695f43b52fe38b362";
> +    hash = "sha256-5GRk0T1iLqmvWI8zvZE3OWEHPS0/zN/Ie9brjZiFpqc=";
> +  };
> +
> +  patches = [
> +    (substituteAll {

Yes, I have tried it, and it doesn't work. Maybe there's a way to do it with some `buildEnv` shenanigans, but I couldn't figure them out.
