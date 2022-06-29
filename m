From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update nginx
Date: Wed, 29 Jun 2022 04:46:32 +0000
Message-ID: <179055.rc909192785@nixpkgs.nixlore.dev>
In-Reply-To: <179055.rc908872689@nixpkgs.nixlore.dev>
References: <179055@nixpkgs.nixlore.dev> <179055.rc908872689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179055#discussion_r909192785
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-sandbox.nix b/nixos/tests/nginx-sandbox.nix
> @@ -10,6 +10,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>      nixpkgs.overlays = [
>        (self: super: {
>          nginx-lua = super.nginx.override {
> +          pcre = pkgs.pcre;

As a temporary solution, I replaced pcre with pcre2.
Or do you have another solution?
