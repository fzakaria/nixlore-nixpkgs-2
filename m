From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: 1.0.0-rc12 -> 1.0.0
Date: Fri, 18 Feb 2022 08:02:32 +0000
Message-ID: <160546.rc809755668@nixpkgs.nixlore.dev>
In-Reply-To: <160546.patch.7d57438b809b@nixpkgs.nixlore.dev>
References: <160546@nixpkgs.nixlore.dev> <160546.patch.7d57438b809b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160546#discussion_r809755668
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -27,12 +28,15 @@ buildGoModule rec {
>      ./skip_test_requiring_dotgit.patch
>    ];
>  
> -  nativeBuildInputs = [ protobuf installShellFiles ];
> -  # Required for TestGitCloner
> -  checkInputs = [ git ];
> +  nativeBuildInputs = [ installShellFiles ];

nice
