From: "npulidomateo" <npulidomateo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reinit typora
Date: Fri, 13 Oct 2023 08:34:07 +0000
Message-ID: <259450.rc1357954338@nixpkgs.nixlore.dev>
In-Reply-To: <259450.rc1357495760@nixpkgs.nixlore.dev>
References: <259450@nixpkgs.nixlore.dev> <259450.rc1357495760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259450#discussion_r1357954338
X-GitHub-Login: npulidomateo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  version = "1.7.5";
> +  src = fetchurl {
> +    url = "https://download.typora.io/linux/typora_${version}_amd64.deb";
> +    sha256 = "sha256-4Q+fx1kNu98+nxnI/7hLhE6zOdNsaAiAnW6xVd+hZOI=";
> +  };
> +
> +  typoraBase = stdenv.mkDerivation {
> +    system = "x86_64-linux";

It does nothing, removed.
