From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: init at 20200726
Date: Sun, 16 May 2021 07:30:57 +0000
Message-ID: <121999.rc633055675@nixpkgs.nixlore.dev>
In-Reply-To: <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
References: <121999@nixpkgs.nixlore.dev> <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121999#discussion_r633055675
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xjobs/default.nix b/pkgs/tools/misc/xjobs/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    flex
> +    which
> +  ];
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> +  doCheck = true;

```suggestion
```
Set to true by default
