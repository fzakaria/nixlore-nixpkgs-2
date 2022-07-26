From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.19
Date: Tue, 26 Jul 2022 12:20:03 +0000
Message-ID: <143475.rc929894365@nixpkgs.nixlore.dev>
In-Reply-To: <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
References: <143475@nixpkgs.nixlore.dev> <143475.patch.2c888d48f83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143475#discussion_r929894365
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-jQKoj55ty68yMDOa7/ulH1xZdI1GUoFyiPWdBHRWDNM=";
> +  };
> +
> +  checkInputs = [ getent ];
> +
> +  vendorSha256 = "sha256-IJ2Gq5z1oNvcpWPh+BMs46VZMN1lHyE+M7kUinTSRr8=";

`sha256-S2uy57R9W5CJtL8M6kYyaOaRXlUGtCPojvyjG8XT/G0=`
