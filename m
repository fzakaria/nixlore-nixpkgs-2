From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tang: create module for tang server
Date: Sun, 08 Oct 2023 12:21:44 +0000
Message-ID: <247037.rc1349688234@nixpkgs.nixlore.dev>
In-Reply-To: <247037.rc1342965399@nixpkgs.nixlore.dev>
References: <247037@nixpkgs.nixlore.dev> <247037.rc1342965399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247037#discussion_r1349688234
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tang.nix b/nixos/modules/services/security/tang.nix
> @@ -0,0 +1,95 @@
> [...]
> +        ProtectSystem = "strict";
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "@system-service" "~@privileged" "~@resources" ];
> +      };
> +    };

Yes, the definition available in their repository is really basic.
