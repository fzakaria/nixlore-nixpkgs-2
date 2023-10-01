From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Sun, 01 Oct 2023 13:58:23 +0000
Message-ID: <255688.rc1342140323@nixpkgs.nixlore.dev>
In-Reply-To: <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev> <255688.patch.70f36277f975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#discussion_r1342140323
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yu/yunfaavatar/package.nix b/pkgs/by-name/yu/yunfaavatar/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  strictDeps = true;
> +  buildInputs = [bash imagemagick];
> +#  nativeBuildInputs = [makeWrapper];
> +
> +#  postInstall = ''
> +#    wrapProgram $out/bin/yunfaavatar \
> +#      --set PATH ${lib.makeBinPath ([  ])}
> +#  '';

```suggestion
```
