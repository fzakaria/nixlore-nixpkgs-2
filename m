From: "Mephistophiles" <Mephistophiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: init at 0.6.1
Date: Sun, 25 Apr 2021 13:59:24 +0000
Message-ID: <120587.rc619820749@nixpkgs.nixlore.dev>
In-Reply-To: <120587.rc619818760@nixpkgs.nixlore.dev>
References: <120587@nixpkgs.nixlore.dev> <120587.rc619818760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120587#discussion_r619820749
X-GitHub-Login: Mephistophiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/simple-http-server/default.nix b/pkgs/servers/simple-http-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  # Currently no tests are implemented, so we avoid building the package twice
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Simple http server in Rust (Windows/Mac/Linux)";
> +    homepage = "https://github.com/TheWaWaR/simple-http-server";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;

Fixed. Thanks
