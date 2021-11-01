From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logstash: Add logstashJvmOptionsFile option
Date: Mon, 01 Nov 2021 15:11:58 +0000
Message-ID: <144123.rc740289779@nixpkgs.nixlore.dev>
In-Reply-To: <144123.patch.f692dc62c811@nixpkgs.nixlore.dev>
References: <144123@nixpkgs.nixlore.dev> <144123.patch.f692dc62c811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144123#discussion_r740289779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logstash.nix b/nixos/modules/services/logging/logstash.nix
> @@ -152,6 +156,16 @@ in
> [...]
> +        example = ''
> +          -Xms2g
> +          -Xmx2g
> +        '';
> +      };
> +
>  
>      };

```suggestion
      };
    };
```
