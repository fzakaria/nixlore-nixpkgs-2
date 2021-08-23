From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Mon, 23 Aug 2021 21:40:07 +0000
Message-ID: <133901.rc694328015@nixpkgs.nixlore.dev>
In-Reply-To: <133901.rc694311671@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.rc694311671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r694328015
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  rev = "8959";
> +  version = "21.2.0";
> +  rev = "12498";
>  
>    src = fetchurl {
>      url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-server-${version}-${rev}.zip";
> -    sha256 = "0c30qzd6awlw0zx91rk6na0mmgykqkgrw9ychx18ivjwma0hr0sc";
> +    sha256 = "a465d23c55bd853636af6cff277b85665054fbd5864a8f13b48b2979f04ccac6";

I was generating them using `sha256sum`, which seemed to work. I have since then learned that `nix-prefetch-url` is the preferred way to generate these hashes. Is replacing these with the generated ones from `nix-prefetch-url` okay?
