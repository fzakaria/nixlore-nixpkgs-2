From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonsai: init at 1.0.2
Date: Mon, 06 Nov 2023 18:06:23 +0000
Message-ID: <233892.rc1383756286@nixpkgs.nixlore.dev>
In-Reply-To: <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
References: <233892@nixpkgs.nixlore.dev> <233892.patch.b4d847ed27ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233892#discussion_r1383756286
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bonsai/default.nix b/pkgs/tools/misc/bonsai/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  doCheck = true;
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = with lib; {
> +    description = "Bonsai is a Finite State Machine structured as a tree";

```suggestion
    description = "Finite State Machine structured as a tree";
```
`meta.description` should not repeat the package name.
