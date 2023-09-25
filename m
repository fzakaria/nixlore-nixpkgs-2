From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] httpx: init at 0.43.3
Date: Mon, 25 Sep 2023 21:34:52 +0000
Message-ID: <257088.rc1336410737@nixpkgs.nixlore.dev>
In-Reply-To: <257088@nixpkgs.nixlore.dev>
References: <257088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257088#discussion_r1336410737
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sv/svchttpx/package.nix b/pkgs/by-name/sv/svchttpx/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +let
> +  mavenJdk17 = maven.override {
> +    jdk = graalvm17-ce;
> +  };
> +  metadataVersion = "0.3.4";
> +in
> +mavenJdk17.buildMavenPackage rec {
> +  pname = "svchttpx";

Not sure about the name, but `httpx` is [already taken](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/tools/security/httpx/default.nix#L27)...
