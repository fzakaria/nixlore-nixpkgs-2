From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bookstack: init at 0.31.7, nixos/bookstack: init
Date: Tue, 19 Jan 2021 15:35:29 +0000
Message-ID: <109711.rc560268504@nixpkgs.nixlore.dev>
In-Reply-To: <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
References: <109711@nixpkgs.nixlore.dev> <109711.patch.625ca89650b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109711#discussion_r560268504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/bookstack/default.nix b/pkgs/servers/web-apps/bookstack/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +in package.override rec {
> +  name = "bookstack";
> +  version = "0.31.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "bookstackapp";
> +    repo = "${name}";

```suggestion
    repo = name;
```
