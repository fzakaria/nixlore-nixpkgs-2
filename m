From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Tue, 09 Jun 2020 03:51:04 +0000
Message-ID: <89545.rc437122539@nixpkgs.nixlore.dev>
In-Reply-To: <89545.rc437046606@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.rc437046606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r437122539
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/faust/faust2lv2.nix b/pkgs/applications/audio/faust/faust2lv2.nix
> @@ -10,6 +10,6 @@ faust.wrapWithBuildEnv {
>  
>    baseName = "faust2lv2";
>  
> -  propagatedBuildInputs = [ boost lv2 qt4 which ];
> +  propagatedBuildInputs = [ boost lv2_1_16 qt4 which ];

I missed that, thanks!

Since we where on unstable already for different reasons, I just updated to the latest commit. For good measure, I updated te llvm version that is used.
