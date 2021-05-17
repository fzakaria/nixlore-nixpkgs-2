From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yafetch: init at unstable-2021-05-13
Date: Mon, 17 May 2021 16:07:35 +0000
Message-ID: <122839.rc633666125@nixpkgs.nixlore.dev>
In-Reply-To: <122839.rc632310333@nixpkgs.nixlore.dev>
References: <122839@nixpkgs.nixlore.dev> <122839.rc632310333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122839#discussion_r633666125
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/yafetch/default.nix b/pkgs/tools/misc/yafetch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "yafetch";
> +  version = "unstable-2021-05-13";
> +
> +  src = fetchFromGitLab {
> +    owner = "cyberkitty";
> +    repo = "yafetch";

:+1:
