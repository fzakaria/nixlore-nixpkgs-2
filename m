From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-limit: 0.0.8, shellhub-agent: 0.6.4
Date: Fri, 30 Apr 2021 12:23:33 +0000
Message-ID: <120950.rc623835379@nixpkgs.nixlore.dev>
In-Reply-To: <120950.rc623520126@nixpkgs.nixlore.dev>
References: <120950@nixpkgs.nixlore.dev> <120950.rc623520126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120950#discussion_r623835379
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/shellhub-agent/fix-go-mod-deps.patch b/pkgs/applications/networking/shellhub-agent/fix-go-mod-deps.patch
> @@ -0,0 +1,128 @@
> +diff --git a/agent/go.mod b/agent/go.mod
> +index c075083..b79726e 100644
> +--- a/agent/go.mod
> ++++ b/agent/go.mod
> +@@ -28,6 +28,7 @@ require (
> + 	github.com/pkg/errors v0.9.1

This will not be part of new release as this cannot be upstreamed anymore. We are finishing 0.7.0 release now.
