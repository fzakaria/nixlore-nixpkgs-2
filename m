From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Wed, 05 May 2021 19:09:22 +0000
Message-ID: <121655.rc626828469@nixpkgs.nixlore.dev>
In-Reply-To: <121655.rc625598885@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.rc625598885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r626828469
X-GitHub-Login: nlewo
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

That's what is recommended by our manual in https://nixos.org/manual/nixpkgs/unstable/#sec-package-naming
