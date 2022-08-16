From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ladybird: unstable-2022-07-20 -> unstable-2022-08-14, add nixos test
Date: Tue, 16 Aug 2022 16:09:34 +0000
Message-ID: <186990.rc946981061@nixpkgs.nixlore.dev>
In-Reply-To: <186990.patch.2c81cda2f68c@nixpkgs.nixlore.dev>
References: <186990@nixpkgs.nixlore.dev> <186990.patch.2c81cda2f68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186990#discussion_r946981061
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -273,6 +273,7 @@ in {
>    krb5 = discoverTests (import ./krb5 {});
>    ksm = handleTest ./ksm.nix {};
>    kubernetes = handleTestOn ["x86_64-linux"] ./kubernetes {};
> +  ladybird = handleTest ./ladybird.nix {};

should this be `handleTestOn` or is `platforms` in the ladybird package enough?
