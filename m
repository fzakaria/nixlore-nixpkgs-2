From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 22:55:54 +0000
Message-ID: <200756.rc1040188471@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038656684@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038656684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1040188471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-java/Makefile b/pkgs/development/tools/protoc-gen-grpc-java/Makefile
> @@ -0,0 +1,28 @@
> +CXX ?= g++

I think we should at least remove the absolute paths which obviously can't work.
