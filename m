From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Sat, 08 May 2021 07:28:20 +0000
Message-ID: <121655.rc628715486@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc626898645@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc626898645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r628715486
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -1,18 +1,45 @@
> [...]
> +    overrides = self: super: {
> +      inherit ofxparse;
> +    };
> +  };
> +in myPythonPackages.buildPythonApplication rec {
>    pname = "ledger-autosync";
> -  version = "1.0.2";
> +  version = "1.0.2-unstable-2021-04-01";

sorry for that. Fixed.
