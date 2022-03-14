From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Mon, 14 Mar 2022 22:31:32 +0000
Message-ID: <162063.rc826432794@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc826424099@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc826424099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826432794
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -6,6 +6,8 @@ let
>    cfg = config.services.logrotate;
>  
>    # deprecated legacy compat settings
> +  # these options will be removed before 22.11 in the following PR:
> +  # https://github.com/NixOS/nixpkgs/pull/164169k

should be https://github.com/NixOS/nixpkgs/pull/164169
