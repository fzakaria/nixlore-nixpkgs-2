From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sat, 18 Sep 2021 15:27:17 +0000
Message-ID: <136039.rc711604204@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc711010805@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc711010805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r711604204
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
> @@ -0,0 +1,18 @@
> +import ./make-test-python.nix ({ lib, ... }:
> +
> +with lib;
> +
> +{
> +  name = "prowlarr";
> +  meta.maintainers = with maintainers; [ ];

ah good catch, thanks!
