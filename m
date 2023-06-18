From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 16:13:22 +0000
Message-ID: <234615.rc1233332786@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227400847@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227400847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233332786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,55 +1,174 @@
> [...]
> +              };
> +            };
> +          })
> +        ]);
> +        description = lib.mdDoc "Attrset of dconf profiles.";
> +      };
> +
> +      defaultProfile = lib.mkOption {

Yeah, I do not see the point. I would not add it nor document it unless there is a reason to do it. We can provide convenient options for common use cases but we do not really need to provide a copy of upstream documentation for every trivial feature.
