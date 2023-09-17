From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrpc: init at 3.2.0
Date: Sun, 17 Sep 2023 16:33:13 +0000
Message-ID: <255574.rc1328114844@nixpkgs.nixlore.dev>
In-Reply-To: <255574.rc1328041948@nixpkgs.nixlore.dev>
References: <255574@nixpkgs.nixlore.dev> <255574.rc1328041948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255574#discussion_r1328114844
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/arrpc/default.nix b/pkgs/applications/networking/instant-messengers/arrpc/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +buildNpmPackage {
> +  pname = "arrpc";
> +  version = "3.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenAsar";
> +    repo = "arrpc";
> +    # Release commits are not tagged

Opened an issue for this: https://github.com/OpenAsar/arrpc/issues/48
