From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btnx: init at 2019-07-11
Date: Sat, 16 Jan 2021 18:02:59 +0000
Message-ID: <109554.rc558986787@nixpkgs.nixlore.dev>
In-Reply-To: <109554.rc558984989@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev> <109554.rc558984989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554#discussion_r558986787
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -176,6 +176,8 @@ in
>  
>    buildMaven = callPackage ../build-support/build-maven.nix {};
>  
> +  btnx = callPackage ../tools/inputmethods/btnx {};

Performed the change on the next commit.
