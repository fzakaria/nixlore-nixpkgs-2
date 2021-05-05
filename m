From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Wed, 05 May 2021 19:17:28 +0000
Message-ID: <121655.rc626833359@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc625598885@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc625598885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r626833359
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -2,16 +2,24 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "ledger-autosync";
> -  version = "1.0.2";
> +  version = "1.0.2-0b674c";

You are right, fixed.
