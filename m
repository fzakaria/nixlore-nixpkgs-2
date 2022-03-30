From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbrelay: init at 0.9
Date: Wed, 30 Mar 2022 00:00:34 +0000
Message-ID: <166321.rc838001196@nixpkgs.nixlore.dev>
In-Reply-To: <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
References: <166321@nixpkgs.nixlore.dev> <166321.patch.6a5b83906950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166321#discussion_r838001196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/usbrelay/python.nix b/pkgs/os-specific/linux/usbrelay/python.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +  src = usbrelay.src;
> +
> +  buildInputs = [ usbrelay ];
> +
> +  pythonImportsCheck = [ "usbrelay_py" ];
> +
> +  meta = usbrelay.meta;

```suggestion
  inherit (usbrelay) meta;
```
