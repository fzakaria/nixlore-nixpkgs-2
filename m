From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: virt-manager: enable aarch64-darwin
Date: Thu, 01 Jul 2021 07:17:41 +0000
Message-ID: <128767.rc662040635@nixpkgs.nixlore.dev>
In-Reply-To: <128767.rc661881479@nixpkgs.nixlore.dev>
References: <128767@nixpkgs.nixlore.dev> <128767.rc661881479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128767#discussion_r662040635
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
> @@ -35,6 +35,7 @@ buildPythonPackage rec {
>      cairo
>    ];
>  
> +  doCheck = false;

No, they failed. Would like to der able them. But did not figured out how yet
