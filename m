From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] banana-vera: init at 1.3.0
Date: Fri, 09 Jun 2023 02:32:25 +0000
Message-ID: <235454.rc1223769659@nixpkgs.nixlore.dev>
In-Reply-To: <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
References: <235454@nixpkgs.nixlore.dev> <235454.patch.bbe26112d429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235454#discussion_r1223769659
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/banana-vera/default.nix b/pkgs/development/tools/analysis/banana-vera/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  meta = {
> +    mainProgram = "vera++";
> +    description = "A fork of vera using python3.10";
> +    homepage = "https://github.com/Epitech/banana-vera";
> +    license = [ lib.licenses.boost ];
> +    maintainers = with lib.maintainers; [ sigmanificient ];
> +  };

Would you please add platforms?
