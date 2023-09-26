From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goodhosts: init at v1.1.1
Date: Tue, 26 Sep 2023 03:11:56 +0000
Message-ID: <256548.rc1336578653@nixpkgs.nixlore.dev>
In-Reply-To: <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
References: <256548@nixpkgs.nixlore.dev> <256548.patch.d75c2dbb23b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256548#discussion_r1336578653
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/goodhosts/default.nix b/pkgs/tools/networking/goodhosts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/cli $out/bin/goodhosts
> +  '';
> +
> +
> +  vendorHash = null;

You can remove this empty line for consistent formatting.
```suggestion
  '';

  vendorHash = null;
```
