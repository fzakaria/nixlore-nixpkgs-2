From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:29:36 +0000
Message-ID: <241537.rc1257390429@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.42d69013ec63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257390429
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    mainProgram = "orange-canvas";
> +    description = "Data mining and visualization toolbox for novice and expert alike";
> +    homepage = "https://orangedatamining.com/";
> +    license = [ lib.licenses.gpl3 ];

```suggestion
    license = lib.licenses.gpl3Plus;
```
https://github.com/biolab/orange3/blob/ff152a9daffe9d68963f5a6f2003e96bdcb0d45d/setup.py#L73
