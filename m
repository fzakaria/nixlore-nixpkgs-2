From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: move status page config to `services.nginx`
Date: Fri, 28 Jul 2023 18:08:49 +0000
Message-ID: <245893.rc1277929649@nixpkgs.nixlore.dev>
In-Reply-To: <245893.patch.ecb40c69d802@nixpkgs.nixlore.dev>
References: <245893@nixpkgs.nixlore.dev> <245893.patch.ecb40c69d802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245893#discussion_r1277929649
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -535,11 +535,12 @@ in {
>    nginx-http3 = handleTest ./nginx-http3.nix {};
>    nginx-modsecurity = handleTest ./nginx-modsecurity.nix {};
>    nginx-njs = handleTest ./nginx-njs.nix {};
> +  nginx-proxyprotocol = handleTest ./nginx-proxyprotocol {};

seems irrelevant to the change, is it?
