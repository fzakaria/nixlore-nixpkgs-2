From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tayga: init
Date: Mon, 31 Oct 2022 01:09:45 +0000
Message-ID: <195735.rc1008962530@nixpkgs.nixlore.dev>
In-Reply-To: <195735.patch.3e534cfde55b@nixpkgs.nixlore.dev>
References: <195735@nixpkgs.nixlore.dev> <195735.patch.3e534cfde55b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195735#discussion_r1008962530
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tayga/default.nix b/pkgs/tools/networking/tayga/default.nix
> @@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "1700y121lhvpna49bjpssb7jq1abj9qw5wxgjn8gzp6jm4kpj7rb";
>    };
>  
> +  passthru.tests.teeworlds = nixosTests.tayga;

Is `teeworlds` a typo?
