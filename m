From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packwiz: init
Date: Thu, 26 May 2022 02:24:59 +0000
Message-ID: <174591.rc882260631@nixpkgs.nixlore.dev>
In-Reply-To: <174591.patch.9687b5e62e91@nixpkgs.nixlore.dev>
References: <174591@nixpkgs.nixlore.dev> <174591.patch.9687b5e62e91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174591#discussion_r882260631
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/packwiz/default.nix b/pkgs/tools/games/minecraft/packwiz/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "e71b63ea98283c8c1f0e03ee51ae40f452f22a61";
> +    sha256 = "sha256-XwGacEVfQAduDCSMQFRw7Xnx4bND2zaV7l27B+2u5xg=";
> +  };
> +
> +  vendorSha256 = "sha256-M9u7N4IrL0B4pPRQwQG5TlMaGT++w3ZKHZ0RdxEHPKk=";
> +
> +  meta = with lib; {
> +    description = "A command line tool for editing and distributing Minecraft modpacks, using a git-friendly TOML format.";

```suggestion
    description = "A command line tool for editing and distributing Minecraft modpacks, using a git-friendly TOML format";
```
[Small nitpick](https://github.com/NixOS/nixpkgs/blob/c46c3ccefa2013392ee41fd846ff7e03658bbc2b/CONTRIBUTING.md?plain=1#L43)
