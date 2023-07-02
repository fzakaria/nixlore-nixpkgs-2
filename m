From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Sun, 02 Jul 2023 15:35:17 +0000
Message-ID: <239052.rc1249580556@nixpkgs.nixlore.dev>
In-Reply-To: <239052.patch.db1c2446f84f@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.patch.db1c2446f84f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1249580556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -40599,6 +40599,21 @@ with pkgs;
> [...]
> +          withMultimedia = true;
> +          withLocation = true;
> +          withSerialPort = true;
> +          withTools = true;
> +        };
> +      };
> +    };
> +  in python'.pkgs.callPackage ../tools/security/nitrokey-app2 { };

Please move this in the application file
