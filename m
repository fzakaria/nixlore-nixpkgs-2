From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guayadeque: init at 0.4.7
Date: Sun, 11 Jun 2023 23:28:58 +0000
Message-ID: <237007.rc1225956473@nixpkgs.nixlore.dev>
In-Reply-To: <237007.r1473859840@nixpkgs.nixlore.dev>
References: <237007@nixpkgs.nixlore.dev> <237007.r1473859840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237007#discussion_r1225956473
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/guayadeque/default.nix b/pkgs/applications/audio/guayadeque/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  patches = [
> +    (fetchpatch {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/wxwidgets.patch?h=guayadeque-git&id=3a830d61daa64cd720cb5fda81f88a22dcce726f";
> +      hash = "sha256-mQw6+X1rBj62azVv4WN9qaBYpT3hQA6aANukwLy0dC8=";
> +    })
> +  ];
> +
> +  postPatch = "rm build";

```suggestion
  postPatch = ''
    rm build
  '';
```
