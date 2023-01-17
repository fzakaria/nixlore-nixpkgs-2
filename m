From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Tue, 17 Jan 2023 00:57:17 +0000
Message-ID: <208161.rc1071653816@nixpkgs.nixlore.dev>
In-Reply-To: <208161.patch.50b8c237b763@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev> <208161.patch.50b8c237b763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#discussion_r1071653816
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -62,7 +67,15 @@ let self = {
> [...]
> +
>      inputs = [ openssl ];
> +
> +    meta = with lib; {
> +      description = "Validates Akamai v2 query string tokens";
> +      homepage = "https://github.com/kaltura/nginx-akamai-token-validate-module";
> +      license = with licenses; [ bsd2 ];
> +      maintainers = with maintainers; [ agpl3 ];

what?
