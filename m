From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: disable problematic tests on darwin
Date: Tue, 09 Nov 2021 05:25:36 +0000
Message-ID: <145147.rc745297906@nixpkgs.nixlore.dev>
In-Reply-To: <145147.patch.b29b776ea582@nixpkgs.nixlore.dev>
References: <145147@nixpkgs.nixlore.dev> <145147.patch.b29b776ea582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145147#discussion_r745297906
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -34,6 +34,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    doCheck = true;
> +  # these tests fail on darwin hydra but nowhere else

That's apparently not true: https://github.com/NixOS/nixpkgs/issues/142875#issuecomment-963735898
