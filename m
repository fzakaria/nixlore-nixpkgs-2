From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hugegraph: init at 1.0.0
Date: Tue, 06 Dec 2022 12:57:55 +0000
Message-ID: <200756.rc1040941484@nixpkgs.nixlore.dev>
In-Reply-To: <200756.rc1038656684@nixpkgs.nixlore.dev>
References: <200756@nixpkgs.nixlore.dev> <200756.rc1038656684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200756#discussion_r1040941484
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-java/Makefile b/pkgs/development/tools/protoc-gen-grpc-java/Makefile
> @@ -0,0 +1,28 @@
> +CXX ?= g++

I've removed the absolute paths, and included a comment that references the source.
