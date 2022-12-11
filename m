From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: init at 1.27.0
Date: Sun, 11 Dec 2022 23:29:24 +0000
Message-ID: <202085.rc1045316320@nixpkgs.nixlore.dev>
In-Reply-To: <202085.rc1045083081@nixpkgs.nixlore.dev>
References: <202085@nixpkgs.nixlore.dev> <202085.rc1045083081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202085#discussion_r1045316320
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-lQA6wWwfVfOcJqI1XdOuKnMk0hPMiMPEIa8Kb/2mvlI=";
> +  };
> +
> +  vendorSha256 = "sha256-6yEQkHtMz6YBhWSE2ga+DBb+m5HuCdMuJYmxhS59lnw=";
> +
> +  ldflags = [ "-X" "github.com/supabase/cli/cmd.version=${version}" ];
> +
> +  doCheck = false; # tests are trying to connect to localhost

There are a lot of integration tests that would be hard to filter out.
