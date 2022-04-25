From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.imbox: init at 0.1.0
Date: Mon, 25 Apr 2022 07:44:47 +0000
Message-ID: <170213.rc857343222@nixpkgs.nixlore.dev>
In-Reply-To: <170213.patch.03660ca91cd8@nixpkgs.nixlore.dev>
References: <170213@nixpkgs.nixlore.dev> <170213.patch.03660ca91cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170213#discussion_r857343222
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imbox/default.nix b/pkgs/development/python-modules/imbox/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "imbox";
> +    rev = "73ef2267ee6f9af927c30be68009552fc2b0bdbe";
> +    sha256 = "sha256-4qMchhpkZK3cmrtRSd18PLaz/vaIE+jBIjfJnI11SWk=";
> +  };
> +
> +  patches = [
> +    ./patches/Support-to-connect-163-mail-server.patch
> +    ./patches/Support-to-parse-chinese-attachment-file-name.patch

Please link to the upstream issue for the patches.
