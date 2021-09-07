From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Tue, 07 Sep 2021 11:46:37 +0000
Message-ID: <136751.rc703437851@nixpkgs.nixlore.dev>
In-Reply-To: <136751.rc703080786@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev> <136751.rc703080786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#discussion_r703437851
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

Fixed this by keeping the heredoc on the same indent level as others - doesn't seem to affect the result.  Thanks!
