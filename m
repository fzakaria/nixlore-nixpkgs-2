From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 31 Jan 2023 17:41:20 +0000
Message-ID: <175000.rc1092277922@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1092277245@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1092277245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1092277922
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/opensearch/default.nix b/pkgs/servers/search/opensearch/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "opensearch";
> +  version = "2.5.0";
> +
> +  src = fetchurl {
> +    url = "https://artifacts.opensearch.org/releases/bundle/opensearch/${version}/opensearch-2.5.0-linux-x64.tar.gz";

haha did it now too 😂
