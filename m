From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grafana-agent module
Date: Wed, 15 Jun 2022 10:22:38 +0000
Message-ID: <177743.rc897805060@nixpkgs.nixlore.dev>
In-Reply-To: <177743.patch.31b47913f37b@nixpkgs.nixlore.dev>
References: <177743@nixpkgs.nixlore.dev> <177743.patch.31b47913f37b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177743#discussion_r897805060
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -189,6 +189,7 @@ in {
>    google-oslogin = handleTest ./google-oslogin {};
>    gotify-server = handleTest ./gotify-server.nix {};
>    grafana = handleTest ./grafana.nix {};
> +  grafana-agent = handleTest ./grafana-agent.nix {};

Please also add a passthru.tests in the grafana-agent package so that ofBorg is picking this up.
