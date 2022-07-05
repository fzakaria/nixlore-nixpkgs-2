From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsonnet-language-server: init at 0.7.2
Date: Tue, 05 Jul 2022 10:20:47 +0000
Message-ID: <176144.rc913635196@nixpkgs.nixlore.dev>
In-Reply-To: <176144.patch.9dc9efefc458@nixpkgs.nixlore.dev>
References: <176144@nixpkgs.nixlore.dev> <176144.patch.9dc9efefc458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176144#discussion_r913635196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jsonnet-language-server/default.nix b/pkgs/development/tools/jsonnet-language-server/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-hI8eGfHC7la52nImg6BaBxdl9oD/J9q3F3+xbsHrn30=";
> +  };
> +
> +  vendorSha256 = "sha256-UEQogVVlTVnSRSHH2koyYaR9l50Rn3075opieK5Fu7I=";
> +
> +  ldflags = [
> +    "-X 'main.version=${version}'"

Missing -s -w
