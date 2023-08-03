From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SP800-90B_EntropyAssessment: init at 1.1.6
Date: Thu, 03 Aug 2023 07:15:28 +0000
Message-ID: <246568.rc1282753361@nixpkgs.nixlore.dev>
In-Reply-To: <246568.rc1282136796@nixpkgs.nixlore.dev>
References: <246568@nixpkgs.nixlore.dev> <246568.rc1282136796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246568#discussion_r1282753361
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sp800-90bEntropyAssessment/default.nix b/pkgs/tools/misc/sp800-90bEntropyAssessment/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ea_* $out/bin
> +  '';
> +
> +  meta = {
> +    homepage = "";
> +    description = "";

They are filled in now.
