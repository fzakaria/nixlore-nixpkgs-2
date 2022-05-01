From: "Stekke" <Stekke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factor is not runnable
Date: Sun, 01 May 2022 09:43:11 +0000
Message-ID: <136400.c1114185831@nixpkgs.nixlore.dev>
In-Reply-To: <136400@nixpkgs.nixlore.dev>
References: <136400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136400#issuecomment-1114185831
X-GitHub-Login: Stekke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave this a try both on `nixos-21.11` and `e886a0d36a047bc11982ca1bf5f6fa0e7dcbbe84` and it works on both for me.
(using  `nix shell nixpkgs/e886a0d36a047bc11982ca1bf5f6fa0e7dcbbe84#factor-lang`)

>   - system: `"x86_64-linux"`
>   - host os: `Linux 5.10.111, NixOS, 21.11 (Porcupine)`
>   - multi-user?: `yes`
>   - sandbox: `yes`
>   - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
>   - channels(root): `"nixos-21.11.335288.3ddd960a3b5"`
>   - channels(stekke): `"home-manager"`
>   - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maybe the difference is in the multi-user / sandbox ?
