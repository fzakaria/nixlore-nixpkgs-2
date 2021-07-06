From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fort-validator: init at 1.5.0
Date: Tue, 06 Jul 2021 12:45:22 +0000
Message-ID: <129389.rc664520932@nixpkgs.nixlore.dev>
In-Reply-To: <129389.rc664477518@nixpkgs.nixlore.dev>
References: <129389@nixpkgs.nixlore.dev> <129389.rc664477518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129389#discussion_r664520932
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/fort-validator/default.nix b/pkgs/tools/networking/fort-validator/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  pname = "fort-validator";
> +  version = "1.5.0";
> +
> +  src = fetchFromGitHub {
> +    rev = "v${version}";
> +    owner = "NICMx";
> +    repo = "FORT-validator";
> +    sha256 = "sha256-sldN/xg+agdunTln2q03XEjSwyDtDJucv+9YizP4nw8=";

Done
