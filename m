From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] d2: init at 0.0.13
Date: Mon, 28 Nov 2022 10:40:29 +0000
Message-ID: <202355.rc1033381900@nixpkgs.nixlore.dev>
In-Reply-To: <202355.patch.9044046541f7@nixpkgs.nixlore.dev>
References: <202355@nixpkgs.nixlore.dev> <202355.patch.9044046541f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202355#discussion_r1033381900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/d2/default.nix b/pkgs/tools/text/d2/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X oss.terrastruct.com/d2/lib/version.Version=${version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = "installManPage ci/release/template/man/d2.1";

```suggestion
  postInstall = ''
    installManPage ci/release/template/man/d2.1
  '';
```
