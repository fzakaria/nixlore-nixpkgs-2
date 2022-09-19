From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svg2pdf: init at 0.4.0
Date: Mon, 19 Sep 2022 13:15:24 +0000
Message-ID: <191914.rc974234737@nixpkgs.nixlore.dev>
In-Reply-To: <191914.patch.152aad4f85c9@nixpkgs.nixlore.dev>
References: <191914@nixpkgs.nixlore.dev> <191914.patch.152aad4f85c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191914#discussion_r974234737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/svg2pdf/default.nix b/pkgs/tools/graphics/svg2pdf/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    lockFile = ./Cargo.lock;
> +  };
> +  postPatch = ''
> +    ln -s ${./Cargo.lock} Cargo.lock
> +  '';
> +  passthru.updateScript = ./update.sh;
> +
> +  doCheck = true;

```suggestion
  doCheck = true;

  passthru.updateScript = ./update.sh;

```
