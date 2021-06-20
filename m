From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/btrbk: add module and test
Date: Sun, 20 Jun 2021 19:57:48 +0000
Message-ID: <127479.rc654981688@nixpkgs.nixlore.dev>
In-Reply-To: <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
References: <127479@nixpkgs.nixlore.dev> <127479.patch.72894352b89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127479#discussion_r654981688
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -48,6 +48,7 @@ in
>    boot-stage1 = handleTest ./boot-stage1.nix {};
>    borgbackup = handleTest ./borgbackup.nix {};
>    botamusique = handleTest ./botamusique.nix {};
> +  btrbk = handleTest ./btrbk.nix {};

Can you add this test to the btrbk package's `passthru.tests`?
