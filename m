From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Fri, 10 Sep 2021 17:43:49 +0000
Message-ID: <136119.rc706362084@nixpkgs.nixlore.dev>
In-Reply-To: <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev> <136119.patch.6b960506f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#discussion_r706362084
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pipe-viewer/default.nix b/pkgs/applications/video/pipe-viewer/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    owner = "trizen";
> +    repo = "pipe-viewer";
> +    rev = version;
> +    hash = "sha256-XoTOjUzhJD3Q0sENe9m5etqbAfBh83B/xmRmqz8zETU=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ] ++
> +    lib.optionals withGtk3 [ wrapGAppsHook ];

```suggestion
  nativeBuildInputs = [ makeWrapper ]
    ++ lib.optionals withGtk3 [ wrapGAppsHook ];
```
