From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add grafana-agent module
Date: Wed, 15 Jun 2022 10:25:01 +0000
Message-ID: <177743.rc897807500@nixpkgs.nixlore.dev>
In-Reply-To: <177743.rc897805060@nixpkgs.nixlore.dev>
References: <177743@nixpkgs.nixlore.dev> <177743.rc897805060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177743#discussion_r897807500
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -189,6 +189,7 @@ in {
>    google-oslogin = handleTest ./google-oslogin {};
>    gotify-server = handleTest ./gotify-server.nix {};
>    grafana = handleTest ./grafana.nix {};
> +  grafana-agent = handleTest ./grafana-agent.nix {};

Good idea
