From: "danielphan2003" <danielphan2003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Sun, 09 Jan 2022 16:49:38 +0000
Message-ID: <114419.rc780805544@nixpkgs.nixlore.dev>
In-Reply-To: <114419.patch.d1c86bb141be@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev> <114419.patch.d1c86bb141be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#discussion_r780805544
X-GitHub-Login: danielphan2003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-appservices/as-formats.nix b/nixos/modules/services/misc/matrix-appservices/as-formats.nix
> @@ -0,0 +1,160 @@
> [...]
> +    '';
> +  };
> +
> +  matrix-appservice = {
> +    startupScript = ''
> +      ${command} \
> +        --config=$SETTINGS_FILE \
> +        --port=$(echo ${asConfig.listenAddress} | sed 's/.*://') \

Where is asConfig.listenAddress defined?
