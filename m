From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-dqlite: init at 1.7.0
Date: Mon, 18 Jan 2021 19:27:20 +0000
Message-ID: <94924.rc559761347@nixpkgs.nixlore.dev>
In-Reply-To: <94924.patch.3d67c746e5d1@nixpkgs.nixlore.dev>
References: <94924@nixpkgs.nixlore.dev> <94924.patch.3d67c746e5d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94924#discussion_r559761347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/go-dqlite/default.nix b/pkgs/tools/admin/go-dqlite/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, buildGoModule
> +, fetchFromGitHub
> +, sqlite-replication
> +, dqlite
> +, raft-canonical
> +, libco-canonical
> +}:
> +buildGoModule rec {

```suggestion
}:

buildGoModule rec {
```
