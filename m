From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cagebreak: init at 1.4.2
Date: Tue, 06 Oct 2020 02:18:59 +0000
Message-ID: <99604.rc499969358@nixpkgs.nixlore.dev>
In-Reply-To: <99604.rc499322504@nixpkgs.nixlore.dev>
References: <99604@nixpkgs.nixlore.dev> <99604.rc499322504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99604#discussion_r499969358
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
> @@ -0,0 +1,81 @@
> [...]
> +      before = [ "multi-user.target" ];
> +      environment = {
> +        HOME = "/home/alice";
> +      };
> +      unitConfig = {
> +        type = "oneshot";
> +        RemainAfterExit = true;
> +        user = "alice";

Fixed
