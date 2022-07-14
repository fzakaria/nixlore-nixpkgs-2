From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 19:34:30 +0000
Message-ID: <169497.rc921505708@nixpkgs.nixlore.dev>
In-Reply-To: <169497.rc921438126@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.rc921438126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921505708
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20519,6 +20519,8 @@ with pkgs;
>  
>    protobuf = protobuf3_19;
>  
> +  protobuf3_21 = callPackage ../development/libraries/protobuf/3.21.nix { };
> +  protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix { };

I would prefer both, as you may need to introduce a specific version for some dev environments.
