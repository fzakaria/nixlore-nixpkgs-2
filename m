From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijuice: init at 1.7
Date: Thu, 13 Jan 2022 18:51:07 +0000
Message-ID: <154773.rc784238374@nixpkgs.nixlore.dev>
In-Reply-To: <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
References: <154773@nixpkgs.nixlore.dev> <154773.patch.5d888bff2777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154773#discussion_r784238374
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pijuice/default.nix b/pkgs/development/python-modules/pijuice/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  PIJUICE_BUILD_BASE = 1;
> +
> +  sourceRoot = "source/Software/Source";
> +
> +  propagatedBuildInputs = [ smbus-cffi urwid ];
> +
> +

```suggestion
```

Remove extra line.
