From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supabase-cli: init at 1.27.0
Date: Sat, 10 Dec 2022 13:02:00 +0000
Message-ID: <202085.rc1045083081@nixpkgs.nixlore.dev>
In-Reply-To: <202085.patch.409788f4f006@nixpkgs.nixlore.dev>
References: <202085@nixpkgs.nixlore.dev> <202085.patch.409788f4f006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202085#discussion_r1045083081
X-GitHub-Login: Mindavi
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

Is there a subset to run that could be useful or no?
