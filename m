From: "mcncm" <mcncm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.qutip: init at 4.5.2
Date: Fri, 27 Nov 2020 23:35:58 +0000
Message-ID: <103412.rc531807631@nixpkgs.nixlore.dev>
In-Reply-To: <103412.rc521206626@nixpkgs.nixlore.dev>
References: <103412@nixpkgs.nixlore.dev> <103412.rc521206626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103412#discussion_r531807631
X-GitHub-Login: mcncm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,65 @@
> +{ stdenv
> +, lib

Hi Sandro,

Thanks for the elaboration. I've removed the dependence on `lib`, added myself as a maintainer, and modified the derivation slightly to add openmp support to qutip.
