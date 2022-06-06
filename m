From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seehecht: init at 3.0.2
Date: Mon, 06 Jun 2022 00:21:31 +0000
Message-ID: <169607.rc889756834@nixpkgs.nixlore.dev>
In-Reply-To: <169607.rc889732286@nixpkgs.nixlore.dev>
References: <169607@nixpkgs.nixlore.dev> <169607.rc889732286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169607#discussion_r889756834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/seehecht/default.nix b/pkgs/tools/text/seehecht/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "sha256-mWGmMtUYeM97SM+/jtOzkAe1usuZT4yOI6PAbiGKe7M=";
> +
> +  postInstall = ''
> +    ln -s $out/bin/seh $out/bin/seehecht
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool to quickly open a markdown document with already filled out frontmatter";

If you really want to but I didn't consider this major nothing to do another review round.
