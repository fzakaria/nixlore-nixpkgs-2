From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quark-engine: init at 21.8.1
Date: Wed, 06 Oct 2021 10:23:52 +0000
Message-ID: <140662.rc723103176@nixpkgs.nixlore.dev>
In-Reply-To: <140662.rc722682129@nixpkgs.nixlore.dev>
References: <140662@nixpkgs.nixlore.dev> <140662.rc722682129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140662#discussion_r723103176
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/quark-engine/default.nix b/pkgs/tools/security/quark-engine/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +}:
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +
> +      # Requires the latest androguard release
> +      androguard = super.androguard.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.4.0a1";

We can.
