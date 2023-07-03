From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prettierd: init at 0.23.4
Date: Mon, 03 Jul 2023 21:30:02 +0000
Message-ID: <241339.rc1251291648@nixpkgs.nixlore.dev>
In-Reply-To: <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
References: <241339@nixpkgs.nixlore.dev> <241339.patch.81bc889cc3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241339#discussion_r1251291648
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prettierd/default.nix b/pkgs/development/tools/prettierd/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doDist = false;
> +
> +  meta = with lib; {
> +    description = "Prettier, as a daemon, for improved formatting speed";
> +    homepage = "https://github.com/fsouza/prettierd";
> +    license = licenses.isc;
> +    changelog = "https://github.com/fsouza/prettierd/blob/main/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/fsouza/prettierd/blob/${srv.rev}/CHANGELOG.md";
```
