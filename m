From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: fix units starting with dash not being able to reload
Date: Sat, 20 Aug 2022 10:23:51 +0000
Message-ID: <186503.rc950679511@nixpkgs.nixlore.dev>
In-Reply-To: <186503.patch.7874b995fba1@nixpkgs.nixlore.dev>
References: <186503@nixpkgs.nixlore.dev> <186503.patch.7874b995fba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186503#discussion_r950679511
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
> @@ -846,6 +885,7 @@ in {
>          assert_contains(out, "restarting the following units: reload-triggers-and-restart-by-as.service, reload-triggers-and-restart.service, simple-restart-service.service, simple-service.service\n")
>          assert_lacks(out, "\nstarting the following units:")
>          assert_lacks(out, "the following new units were started:")
> +

Remove added whitespace
