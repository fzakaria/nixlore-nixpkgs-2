From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwatch: init at 0.3.6
Date: Fri, 10 Jun 2022 16:00:44 +0000
Message-ID: <177188.rc894681724@nixpkgs.nixlore.dev>
In-Reply-To: <177188.patch.dd63da9494c3@nixpkgs.nixlore.dev>
References: <177188@nixpkgs.nixlore.dev> <177188.patch.dd63da9494c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177188#discussion_r894681724
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hwatch/default.nix b/pkgs/tools/misc/hwatch/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "blacknon";
> +    repo = pname;
> +    rev = "d86479f3b101be7c7b4ed0da3f008b5f2bf583fe";
> +    sha256 = "sha256-dGntqLq+wDEsYU1HInX4g7De+WnDZcFpep/zxudlNSk=";
> +  };
> +
> +  cargoPatches = [

Can you add a comment for future maintainers why the patch is needed?
