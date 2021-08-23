From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Mon, 23 Aug 2021 21:41:21 +0000
Message-ID: <133901.rc694328720@nixpkgs.nixlore.dev>
In-Reply-To: <133901.rc694312299@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.rc694312299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r694328720
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gocd-agent/default.nix b/pkgs/development/tools/continuous-integration/gocd-agent/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  rev = "8959";
> +  version = "21.2.0";
> +  rev = "12498";
>  
>    src = fetchurl {
>      url = "https://download.go.cd/binaries/${version}-${rev}/generic/go-agent-${version}-${rev}.zip";
> -    sha256 = "1nirdv82i8x4s1dyb0rmxldh8avappd4g3mbbl6xp7r7s0drcprp";
> +    sha256 = "105e38058cb918bf0ff2c8a2458a911fddf2ff347d8e9ba7c9107972d58439f2";

I am honestly not sure what exactly you're referring to here; Both the URL as well as the hash differ from the `gocd-server` ones; While I'm assuming the same feedback as with that file still applies here, its not a repetition as far as I can tell
