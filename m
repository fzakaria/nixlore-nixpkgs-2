From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding vscoq language server
Date: Tue, 26 Sep 2023 12:05:42 +0000
Message-ID: <256515.rc1337103960@nixpkgs.nixlore.dev>
In-Reply-To: <256515.patch.bca341baba58@nixpkgs.nixlore.dev>
References: <256515@nixpkgs.nixlore.dev> <256515.patch.bca341baba58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256515#discussion_r1337103960
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/vscoq-language-server/default.nix b/pkgs/development/coq-modules/vscoq-language-server/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    fetch = metaFetch ({
> +      release."2.0.1+coq8.18".sha256 = "sha256-bSCXknFGqWTTQEpEPk95tdfjY/CeeSQEYFol5cNHLd4=";
> +      release."2.0.1+coq8.18".rev = "v2.0.1+coq8.18";
> +      inherit location; });
> +    fetched = fetch (if version != null then version else defaultVersion);
> +in
> +ocamlPackages.buildDunePackage {
> +  duneVersion = "3";

```suggestion
```
