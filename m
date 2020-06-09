From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix breaking change in lv2 1.18.0
Date: Tue, 09 Jun 2020 00:38:00 +0000
Message-ID: <89545.rc437074113@nixpkgs.nixlore.dev>
In-Reply-To: <89545.rc437046606@nixpkgs.nixlore.dev>
References: <89545@nixpkgs.nixlore.dev> <89545.rc437046606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89545#discussion_r437074113
X-GitHub-Login: jtojnar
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

What about https://github.com/grame-cncm/faust/commit/7bad68bb6a61cd120f35ab4dfe65fba486733ea1?
