From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Fri, 23 Oct 2020 22:51:12 +0000
Message-ID: <100653.rc511187810@nixpkgs.nixlore.dev>
In-Reply-To: <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511187810
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    webkitgtk
> +    pandoc
> +  ];
> +
> +  mesonFlags = [
> +    "--prefix=${placeholder "out"}"
> +  ];
> +

```suggestion
```
This is implied
