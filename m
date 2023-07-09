From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 00:22:18 +0000
Message-ID: <241537.rc1257389941@nixpkgs.nixlore.dev>
In-Reply-To: <241537.patch.bb83b8f7e1ab@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.patch.bb83b8f7e1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257389941
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-kqh/c0pEWFLqf1BMD79li1MqLpH/4xrdTH9+/7YO/tg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    dictdiffer
> +    commonmark
> +    qasync

```suggestion
```
It seems that `qasync` is not required here.
https://github.com/biolab/orange-canvas-core/blob/6523da9bb654935243da888277da3ae80883f6b0/setup.py#L24-L33
