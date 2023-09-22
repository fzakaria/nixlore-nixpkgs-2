From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Fri, 22 Sep 2023 11:07:12 +0000
Message-ID: <256601.rc1334236501@nixpkgs.nixlore.dev>
In-Reply-To: <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev> <256601.patch.eaf95021d2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#discussion_r1334236501
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -857,6 +857,7 @@ in {
>    victoriametrics = handleTest ./victoriametrics.nix {};
>    vikunja = handleTest ./vikunja.nix {};
>    virtualbox = handleTestOn ["x86_64-linux"] ./virtualbox.nix {};
> +  vpp = handleTestOn ["x86_64-linux"] ./vpp.nix {};

NixOS tests go in a separate commit
