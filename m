From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gocd-server, gocd-agent: 19.3.0-8959 -> 21.2.0-12498
Date: Mon, 23 Aug 2021 21:30:10 +0000
Message-ID: <133901.rc694322753@nixpkgs.nixlore.dev>
In-Reply-To: <133901.rc694312054@nixpkgs.nixlore.dev>
References: <133901@nixpkgs.nixlore.dev> <133901.rc694312054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133901#discussion_r694322753
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/gocd-server/default.nix b/pkgs/development/tools/continuous-integration/gocd-server/default.nix
> @@ -2,12 +2,12 @@
>  
>  stdenv.mkDerivation rec {
>    name = "gocd-server-${version}-${rev}";
> -  version = "19.3.0";
> -  rev = "8959";
> +  version = "21.2.0";
> +  rev = "12498";

Thanks for your feedback! I mostly left the existing code as is, which is why I decided to leave the version and name structure. While your suggested changes simplify the URL indeed, they would also require a little bit more complexity (that is, splitting the String back up again) in the build script. Is that acceptable?
