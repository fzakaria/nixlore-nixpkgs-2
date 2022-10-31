From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Mon, 31 Oct 2022 01:10:43 +0000
Message-ID: <195735.rc1008962825@nixpkgs.nixlore.dev>
In-Reply-To: <195735.patch.8d47058b32f1@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.patch.8d47058b32f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r1008962825
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -620,6 +620,7 @@ in {
>    systemd-misc = handleTest ./systemd-misc.nix {};
>    tandoor-recipes = handleTest ./tandoor-recipes.nix {};
>    taskserver = handleTest ./taskserver.nix {};
> +  tayga = handleTest ./tayga.nix {};

Better to test both the legacy and networkd implementation.
