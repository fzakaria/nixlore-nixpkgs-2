From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Mon, 03 Jul 2023 21:33:00 +0000
Message-ID: <241339.rc1251293027@nixpkgs.nixlore.dev>
In-Reply-To: <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251293027
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  meta = with lib; {
> +    description = "Prettier, as a daemon, for improved formatting speed";
> +    homepage = "https://github.com/fsouza/prettierd";
> +    license = licenses.isc;
> +    changelog = "https://github.com/fsouza/prettierd/blob/main/CHANGELOG.md";
> +    mainProgram = "prettierd";
> +    platforms = lib.platforms.linux;
> +    maintainers = with maintainers; [ NotAShelf n3oney ];

`n3oney` is not in https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix and even that would be the case, please ask them first :)

```suggestion
    maintainers = with maintainers; [ NotAShelf ];
```
