From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Tue, 07 Sep 2021 05:34:43 +0000
Message-ID: <136751.rc703188406@nixpkgs.nixlore.dev>
In-Reply-To: <136751.rc703080786@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev> <136751.rc703080786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#discussion_r703188406
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/taoup/default.nix b/pkgs/tools/misc/taoup/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +      --replace "/bin/bash" "${bash}/bin/bash"
> +  '';
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +        mkdir -p $out/{bin,lib/taoup}

Yeah, it was indented by `nixpkgs-fmt` though - let me see if this can be de-indented :muscle:
