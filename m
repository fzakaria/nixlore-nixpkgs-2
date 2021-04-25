From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simple-http-server: init at 0.6.1
Date: Sun, 25 Apr 2021 13:50:35 +0000
Message-ID: <120587.rc619819519@nixpkgs.nixlore.dev>
In-Reply-To: <120587.patch.303e476a6e28@nixpkgs.nixlore.dev>
References: <120587@nixpkgs.nixlore.dev> <120587.patch.303e476a6e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120587#discussion_r619819519
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/simple-http-server/default.nix b/pkgs/servers/simple-http-server/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Simple http server in Rust (Windows/Mac/Linux)";
> +    homepage = "https://github.com/TheWaWaR/simple-http-server";
> +    license = licenses.mit;
> +    platforms = platforms.linux ++ platforms.darwin;
> +    maintainers = with maintainers; [ backuitist globin ma27 ];

Do does people agree to maintain the package? At first glance, I would say that this is copy-&-paste error.
