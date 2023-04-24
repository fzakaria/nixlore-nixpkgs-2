From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: init at 0.17.5
Date: Mon, 24 Apr 2023 16:57:00 +0000
Message-ID: <227059.rc1175561227@nixpkgs.nixlore.dev>
In-Reply-To: <227059.rc1174838336@nixpkgs.nixlore.dev>
References: <227059@nixpkgs.nixlore.dev> <227059.rc1174838336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227059#discussion_r1175561227
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/slskd/default.nix b/pkgs/servers/web-apps/slskd/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  version = "0.17.5";
> +
> +  # TODO build this via npm
> +  wwwroot = stdenv.mkDerivation {
> +    inherit version;
> +    pname = "${pname}-wwwroot";
> +
> +    src = fetchurl {

Yeah it would definitely be better. But then, we have to build the web ui ourselves: I didn't try yet, and you were stuck on this in your gist, right?
