From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.3.6 > 1.4.3
Date: Wed, 15 Dec 2021 12:05:19 +0000
Message-ID: <148612.rc769563976@nixpkgs.nixlore.dev>
In-Reply-To: <148612.rc769543607@nixpkgs.nixlore.dev>
References: <148612@nixpkgs.nixlore.dev> <148612.rc769543607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148612#discussion_r769563976
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/go-mod.patch b/pkgs/tools/networking/opensnitch/go-mod.patch
> @@ -0,0 +1,24 @@
> [...]
> +-	golang.org/x/sync v0.0.0-20200625203802-6e8e738ad208 // indirect
> +-	golang.org/x/sys v0.0.0-20190606203320-7fc4e5ec1444 // indirect
> +-	golang.org/x/text v0.3.0 // indirect
> ++	golang.org/x/net v0.0.0-20191028085509-fe3aa8a45271
> ++	golang.org/x/sys v0.0.0-20191029155521-f43be2a4598c
> + 	google.golang.org/grpc v1.27.0
> + 	google.golang.org/protobuf v1.26.0
> + )

Haven't checked master or release candidate version. It is of course something wrong with the go.mod file upstream. Maybe with the next version it is fixed :)
