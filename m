From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-eval-jobs: init at 0.0.1
Date: Sun, 10 Oct 2021 17:59:44 +0000
Message-ID: <141167.rc725675168@nixpkgs.nixlore.dev>
In-Reply-To: <141167.patch.eb0588f4b7cb@nixpkgs.nixlore.dev>
References: <141167@nixpkgs.nixlore.dev> <141167.patch.eb0588f4b7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141167#discussion_r725675168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-eval-jobs/default.nix b/pkgs/tools/package-management/nix-eval-jobs/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-LTMW4356f8pvIyfYdOyZbF9yzU8MH9mryQgB4LrwZMI=";
> +  };
> +  buildInputs = [
> +    boost
> +    nixUnstable
> +    nlohmann_json
> +  ];
> +  nativeBuildInputs = [

You missed some whitespace.
