From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: fix database provisioning issues
Date: Sun, 27 Feb 2022 16:00:55 +0000
Message-ID: <162095.rc815459072@nixpkgs.nixlore.dev>
In-Reply-To: <162095.patch.0334498c74e9@nixpkgs.nixlore.dev>
References: <162095@nixpkgs.nixlore.dev> <162095.patch.0334498c74e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162095#discussion_r815459072
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keycloak.nix b/nixos/tests/keycloak.nix
> @@ -40,7 +40,7 @@ let
>  
>            environment.systemPackages = with pkgs; [
>              xmlstarlet
> -            libtidy
> +            html-tidy

`libtidy` was renamed in https://github.com/NixOS/nixpkgs/commit/cc700ad55b3fc4bc257826b3167c3a1247b50a5b.
