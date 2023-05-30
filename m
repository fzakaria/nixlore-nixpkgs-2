From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python311Packages.hdfs: 2.5.8 -> 2.6.0
Date: Tue, 30 May 2023 23:25:59 +0000
Message-ID: <235074.rc1210929165@nixpkgs.nixlore.dev>
In-Reply-To: <235074.patch.68aa95263966@nixpkgs.nixlore.dev>
References: <235074@nixpkgs.nixlore.dev> <235074.patch.68aa95263966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235074#discussion_r1210929165
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdfs/default.nix b/pkgs/development/python-modules/hdfs/default.nix
> @@ -1,35 +1,63 @@
> [...]
> +    nose
> +    pytestCheckHook
> +  ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
>  
> -  pythonImportsCheck = [ "hdfs" ];
> +  pythonImportsCheck = [
> +    "hdfs"
> +  ];

let's avoid polluting the git blame
