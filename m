From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Mon, 28 Mar 2022 12:13:46 +0000
Message-ID: <165484.rc836360965@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.13dc1f09adae@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.13dc1f09adae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r836360965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/contexttimer/default.nix b/pkgs/development/python-modules/contexttimer/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    inherit pname version;
> +    sha256 = "35a1efd389af3f1ca509f33ff23e17d98b66c8fde5ba2a4eb8a8b7fa456598a5";
> +  };
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/brouberol/contexttimer";
> +    description = "A timer as a context manager";
> +    license = licenses.gpl3Only;

Missing maintainer
