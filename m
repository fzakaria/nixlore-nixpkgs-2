From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maccy: init at 0.28.0
Date: Mon, 13 Nov 2023 09:02:36 +0000
Message-ID: <242038.rc1390788583@nixpkgs.nixlore.dev>
In-Reply-To: <242038.patch.08c667636a09@nixpkgs.nixlore.dev>
References: <242038@nixpkgs.nixlore.dev> <242038.patch.08c667636a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242038#discussion_r1390788583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    mkdir -p $out/Applications
> +    unzip -d $out/Applications $src
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "macOS clipboard manager";

```suggestion
    description = "Simple clipboard manager for macOS";
```
The description should start with a capital letter, and ideally reveal *some* details about the program beyond its category :)
