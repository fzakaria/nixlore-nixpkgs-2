From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 20 Jul 2022 14:57:07 +0000
Message-ID: <175000.rc925713470@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r925713470
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +stdenv.mkDerivation (rec {
> +  pname = "opensearch";
> +  version = "2.0.0";
> +
> +  src = fetchurl {
> +    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/2.0.0/opensearch-2.0.0-linux-x64.tar.gz";
> +    sha256 = "0kjnn1wv46wrgk4m9h6zycgg4n0hiv976s8fxmibjb054790dixy";
> +  };

```suggestion
stdenv.mkDerivation (rec {
  pname = "opensearch";
  version = "2.1.0";

  src = fetchurl {
    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${version}/opensearch-${version}-linux-x64.tar.gz";
    sha256 = "sha256-vM1zfg9ORVTTkY8BGh43nr2p5TRzxwtCZKooznGWEeM=";
  };
```
