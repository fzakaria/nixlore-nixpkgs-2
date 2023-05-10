From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gprbuild: fix rpath only when targeting darwin
Date: Wed, 10 May 2023 19:26:49 +0000
Message-ID: <230847.rc1190314337@nixpkgs.nixlore.dev>
In-Reply-To: <230847.rc1190301824@nixpkgs.nixlore.dev>
References: <230847@nixpkgs.nixlore.dev> <230847.rc1190301824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230847#discussion_r1190314337
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gprbuild/gpr-project-darwin-rpath-hook.sh b/pkgs/development/tools/build-managers/gprbuild/gpr-project-darwin-rpath-hook.sh
> @@ -0,0 +1,10 @@
> +fixDarwinRpath() {

Renamed to `fixGprProjectDarwinRpath`.
