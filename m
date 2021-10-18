From: "jpetrucciani" <jpetrucciani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.mdctl-cli init at 1.0.15
Date: Mon, 18 Oct 2021 16:26:55 +0000
Message-ID: <141835.rc731109425@nixpkgs.nixlore.dev>
In-Reply-To: <141835.rc730293804@nixpkgs.nixlore.dev>
References: <141835@nixpkgs.nixlore.dev> <141835.rc730293804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141835#discussion_r731109425
X-GitHub-Login: jpetrucciani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -91,6 +91,24 @@ let
>        '';
>      };
>  
> +    mdctl-cli = super."@medable/mdctl-cli".override {
> +      nativeBuildInputs = with pkgs; [
> +        gcc

Apologies, this was just something I had added in getting it working in the first place!
