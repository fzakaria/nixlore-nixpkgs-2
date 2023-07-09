From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.orange3: init at 3.35.0
Date: Sun, 09 Jul 2023 16:09:55 +0000
Message-ID: <241537.rc1257507349@nixpkgs.nixlore.dev>
In-Reply-To: <241537.rc1257389941@nixpkgs.nixlore.dev>
References: <241537@nixpkgs.nixlore.dev> <241537.rc1257389941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241537#discussion_r1257507349
X-GitHub-Login: lucasew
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

```
> ERROR: Could not find a version that satisfies the requirement qasync (from orange-canvas-core) (from versions: none)
       > ERROR: No matching distribution found for qasync
```
