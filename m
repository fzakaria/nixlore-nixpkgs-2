From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Mon, 05 Dec 2022 13:29:18 +0000
Message-ID: <200756.rc1039605522@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038656684@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038656684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1039605522
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-java/Makefile b/pkgs/development/tools/protoc-gen-grpc-java/Makefile
> @@ -0,0 +1,28 @@
> +CXX ?= g++

I copied the makefile in `protoc-gen-grpc-web` and adapted it slightly. :slightly_smiling_face:
