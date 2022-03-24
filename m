From: "jpathy" <jpathy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.greTunnels: Add ttl option
Date: Thu, 24 Mar 2022 08:04:38 +0000
Message-ID: <165285.rc834019829@nixpkgs.nixlore.dev>
In-Reply-To: <165285.rc832422944@nixpkgs.nixlore.dev>
References: <165285@nixpkgs.nixlore.dev> <165285.rc832422944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165285#discussion_r834019829
X-GitHub-Login: jpathy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -514,12 +514,14 @@ let
>                    local = "192.168.2.1";
>                    remote = "192.168.2.2";
>                    dev = "eth2";
> +                  ttl = 225;

Is there anything needed to be done by me to get this merged?
