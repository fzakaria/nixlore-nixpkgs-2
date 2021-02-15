From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Mon, 15 Feb 2021 00:23:26 +0000
Message-ID: <112959.rc575889640@nixpkgs.nixlore.dev>
In-Reply-To: <112959.rc575873763@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.rc575873763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575889640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    diffutils
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [

Rule of thumb: everything linked against goes to buildInputs and everything executed or what should be in PATH goes to nativeBuildInputs. About all other cross compile issues I would just wait until someone discovers problems while building.
