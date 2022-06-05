From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seehecht: init at 3.0.2
Date: Sun, 05 Jun 2022 20:14:03 +0000
Message-ID: <169607.rc889732286@nixpkgs.nixlore.dev>
In-Reply-To: <169607.patch.98fd9445717b@nixpkgs.nixlore.dev>
References: <169607@nixpkgs.nixlore.dev> <169607.patch.98fd9445717b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169607#discussion_r889732286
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

```suggestion
    description = "Quickly open a markdown document with already filled out frontmatter";
```
