From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/frp: init frp module with a test
Date: Tue, 12 Sep 2023 17:48:19 +0000
Message-ID: <253995.rc1323375962@nixpkgs.nixlore.dev>
In-Reply-To: <253995.rc1323079718@nixpkgs.nixlore.dev>
References: <253995@nixpkgs.nixlore.dev> <253995.rc1323079718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253995#discussion_r1323375962
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp.nix b/nixos/modules/services/networking/frp.nix
> @@ -0,0 +1,99 @@
> [...]
> +            SystemCallArchitectures = "native";
> +            SystemCallFilter = [ "@system-service" ];
> +          };
> +        };
> +      };
> +    };
> +
> +  meta.maintainers = with maintainers; [ zaldnoay ];

Thank you for asking but since I didn't use the tool in the last few month I would probably say no.
