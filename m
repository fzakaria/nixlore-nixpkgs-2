From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 11:11:21 +0000
Message-ID: <256601.rc1334240479@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334240479
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,658 @@
> [...]
> +  unixSectionConf = with cfg.unix;
> +    optionalString interactive ''
> +      interactive
> +    '' + optionalString nodaemon ''
> +      nodaemon
> +    '' + optionalString (log != null) ''
> +      log ${log}
> +    '' + optionalString interactive ''

Your file is so huge Github refuses to show it.
Use  structured settings instead.
