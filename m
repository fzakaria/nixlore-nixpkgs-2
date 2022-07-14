From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: add cmake builder, protobuf3_2{0,1}: init
Date: Thu, 14 Jul 2022 19:56:27 +0000
Message-ID: <169497.rc921521871@nixpkgs.nixlore.dev>
In-Reply-To: <169497.rc921438461@nixpkgs.nixlore.dev>
References: <169497@nixpkgs.nixlore.dev> <169497.rc921438461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169497#discussion_r921521871
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -1,5 +1,6 @@
>  { buildPackages
>  , lib
> +, buildPackagesProtobuf ? buildPackages.protobuf

this was removed, instead using version as a way to find the correct package
