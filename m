From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] kbld: init at 0.37.0
Date: Sun, 07 May 2023 17:22:03 +0000
Message-ID: <230187.rc1186887321@nixpkgs.nixlore.dev>
In-Reply-To: <230187.r1415940094@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev> <230187.r1415940094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187#discussion_r1186887321
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kbld/default.nix b/pkgs/development/tools/kbld/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  subPackages = [ "cmd/kbld" ];
> +
> +  ldflags = [
> +    "-X github.com/vmware-tanzu/carvel-kbld/pkg/kbld/version.Version=${version}"
> +  ];
> +
> +  nativeBuildInputs = [ installShellFiles ];

```suggestion
```

Isn't used.
