From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Fri, 14 Jul 2023 12:12:25 +0000
Message-ID: <243459.rc1263664949@nixpkgs.nixlore.dev>
In-Reply-To: <243459.r1530191530@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev> <243459.r1530191530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#discussion_r1263664949
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irrd/default.nix b/pkgs/servers/irrd/default.nix
> @@ -0,0 +1,157 @@
> [...]
> +, postgresql
> +, postgresqlTestHook
> +, redis
> +}:
> +
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {

Afaicr, the convention for overlayish things is `final: prev: `

But no strong feelings.
