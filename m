From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: Fix build with Go > 1.17
Date: Sun, 20 Nov 2022 00:07:19 +0000
Message-ID: <201947.rc1027162122@nixpkgs.nixlore.dev>
In-Reply-To: <201947.rc1027153911@nixpkgs.nixlore.dev>
References: <201947@nixpkgs.nixlore.dev> <201947.rc1027153911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201947#discussion_r1027162122
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/go.mod b/pkgs/tools/networking/opensnitch/go.mod
> @@ -0,0 +1,16 @@
> +module github.com/evilsocket/opensnitch/daemon
> +
> +go 1.14

This is the upstream reference, I don't want to change it as long as it compiles with the latest go version (1.19)
