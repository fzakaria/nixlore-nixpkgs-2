From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: move status page config to `services.nginx`
Date: Fri, 28 Jul 2023 18:09:27 +0000
Message-ID: <245893.rc1277930166@nixpkgs.nixlore.dev>
In-Reply-To: <245893.patch.ecb40c69d802@nixpkgs.nixlore.dev>
References: <245893@nixpkgs.nixlore.dev> <245893.patch.ecb40c69d802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245893#discussion_r1277930166
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/generic.nix b/pkgs/servers/http/nginx/generic.nix
> @@ -178,7 +178,7 @@ stdenv.mkDerivation {
>    passthru = {
>      inherit modules;
>      tests = {
> -      inherit (nixosTests) nginx nginx-auth nginx-etag nginx-globalredirect nginx-http3 nginx-pubhtml nginx-sandbox nginx-sso nginx-proxyprotocol;
> +      inherit (nixosTests) nginx nginx-auth nginx-etag nginx-globalredirect nginx-http3 nginx-proxyprotocol nginx-pubhtml nginx-sandbox nginx-sso nginx-status-page;

irrelevant to the change too
