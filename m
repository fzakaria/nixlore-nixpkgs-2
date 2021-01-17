From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sun, 17 Jan 2021 22:10:02 +0000
Message-ID: <99330.rc559245833@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc548246139@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc548246139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r559245833
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  timestamp = "202012170459";
> +
> +  src = fetchurl {
> +    url = "https://download.eclipse.org/jdtls/milestones/${version}/jdt-language-server-${version}-${timestamp}.tar.gz";
> +    sha256 = "11qzwf2l737hdv1g7bfcrmdxcrl7g9z2k9nhy9lknlabmhq4mcdl";
> +  };
> +
> +  sourceRoot = ".";

It is necessary because the unpack phase produces multiple directories
