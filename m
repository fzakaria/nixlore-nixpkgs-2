From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/aesmd: add qcnl config
Date: Wed, 13 Jul 2022 13:53:34 +0000
Message-ID: <181347.rc920107787@nixpkgs.nixlore.dev>
In-Reply-To: <181347.rc920078957@nixpkgs.nixlore.dev>
References: <181347@nixpkgs.nixlore.dev> <181347.rc920078957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181347#discussion_r920107787
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aesmd.nix b/nixos/modules/services/security/aesmd.nix
> @@ -63,6 +63,110 @@ in
>          };
>        };
>      };
> +    qcnl.settings = mkOption {

I also prefer the stripped version. Do you want me to add a refactor commit to this PR?
