From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/keycloak: fix database provisioning issues
Date: Mon, 07 Mar 2022 16:44:36 +0000
Message-ID: <162095.rc820894626@nixpkgs.nixlore.dev>
In-Reply-To: <162095.rc815459072@nixpkgs.nixlore.dev>
References: <162095@nixpkgs.nixlore.dev> <162095.rc815459072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162095#discussion_r820894626
X-GitHub-Login: talyz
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

5bc00cce2223251c6b6b613a3946812a1581cad8 seems like the right one, but it doesn't really matter. We should use `html-tidy`, since that's its real name.
