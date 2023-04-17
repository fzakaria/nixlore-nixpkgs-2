From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: add new builder for PHP projects
Date: Mon, 17 Apr 2023 16:10:01 +0000
Message-ID: <225401.rc1168969726@nixpkgs.nixlore.dev>
In-Reply-To: <225401.rc1168568539@nixpkgs.nixlore.dev>
References: <225401@nixpkgs.nixlore.dev> <225401.rc1168568539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225401#discussion_r1168969726
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/robo/default.nix b/pkgs/development/tools/robo/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  vendorHash = "sha256-iCo2MpkhEsZQuOvsgzfmuP7u+DZu2qEykyZzzWoznow=";
> +
> +  meta = with lib; {
> +    description = "Modern task runner for PHP";
> +    license = licenses.mit;
> +    homepage = "https://github.com/consolidation/robo";
> +    maintainers = with maintainers; teams.php.members;

Done.
