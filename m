From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Sat, 13 Mar 2021 15:56:12 +0000
Message-ID: <116181.rc593767588@nixpkgs.nixlore.dev>
In-Reply-To: <116181.r611607558@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev> <116181.r611607558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#discussion_r593767588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blurhash/default.nix b/pkgs/development/python-modules/blurhash/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  doCheck = false;
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "A very compact representation of a placeholder for an image";
> +    homepage = "https://blurha.sh";

Please add yourself as a maintainer.
