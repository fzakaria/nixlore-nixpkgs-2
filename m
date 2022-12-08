From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Thu, 08 Dec 2022 06:41:11 +0000
Message-ID: <204807.rc1042978989@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1042978989
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
> @@ -0,0 +1,32 @@
> [...]
> +        Type = "simple";
> +      };
> +
> +      wantedBy = [ "multi-user.target" ];
> +      path = with pkgs; [ iptables bash iproute2 ]; # required by v2rayA TProxy functionality
> +    };
> +  };
> +}

```suggestion
  };
  
  meta.maintainers = with maintainers; [ elliot ];
}
```
