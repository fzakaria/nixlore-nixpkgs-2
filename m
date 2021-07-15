From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperspace-cli: init at 1.5.1
Date: Thu, 15 Jul 2021 11:50:41 +0000
Message-ID: <130063.rc670389857@nixpkgs.nixlore.dev>
In-Reply-To: <130063.rc669109483@nixpkgs.nixlore.dev>
References: <130063@nixpkgs.nixlore.dev> <130063.rc669109483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130063#discussion_r670389857
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -35,6 +35,25 @@ let
> [...]
>  
> +    hyperspace-cli = super."@hyperspace/cli".override {
> +      nativeBuildInputs = [
> +          pkgs.makeWrapper
> +          pkgs.libtool
> +          pkgs.autoconf
> +          pkgs.automake
> +      ];

i don't like the use of with, as adam said it should, in his words 'die in a fire'. Unless someone can say why with is a better approach to code readability, or not.. This maybe cool kid deep nix lang blackmagic that i don't understand.

@SuperSandro2000 , whats you scope on this, why with , apart from the 16 ascii bytes it saves in the commit?

make me understand...

if it's purely your style, or within the nixpkgs commit standards, then i guess it's the way it is for a good reason.
