From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] codeql: 2.5.9 -> 2.6.2, support darwin
Date: Mon, 04 Oct 2021 09:24:35 +0000
Message-ID: <136592.rc721189393@nixpkgs.nixlore.dev>
In-Reply-To: <136592.rc720877037@nixpkgs.nixlore.dev>
References: <136592@nixpkgs.nixlore.dev> <136592.rc720877037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136592#discussion_r721189393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -1,26 +1,18 @@
> [...]
>    dontBuild = true;
>    dontStrip = true;
>  
>    src = fetchzip {
> -    url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";
> -    sha256 = "sha256-r3Jm+VYjn0Dz4BCSbADbgTWL1owbyIXlkoj6mOmZcZk=";
> +    url =
> +      "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";

Yes, I am sure. nixfmt has an old fashioned idea about line lengths and nixpkgs-fmt does not reverse that decission.
