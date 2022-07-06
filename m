From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authelia: init at 4.36.2
Date: Wed, 06 Jul 2022 20:19:24 +0000
Message-ID: <180381.rc915221939@nixpkgs.nixlore.dev>
In-Reply-To: <180381.patch.81557e19e27d@nixpkgs.nixlore.dev>
References: <180381@nixpkgs.nixlore.dev> <180381.patch.81557e19e27d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180381#discussion_r915221939
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "4.36.2";
> +in
> +stdenv.mkDerivation {
> +  inherit pname;
> +  inherit version;
> +
> +  src = fetchzip {
> +    url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-v${version}-linux-amd64.tar.gz";

At the very least, we should also support arm and arm64 binaries, seeing that they are provided by the upstream.
