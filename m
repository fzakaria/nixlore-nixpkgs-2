From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 16 Jan 2021 10:54:57 +0000
Message-ID: <99330.rc558839517@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc548246139@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc548246139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r558839517
X-GitHub-Login: matt-snider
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

Gave it a shot, but the build errors out with "unpacker produced multiple directories"
