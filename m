From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osx-cpu-temp: Init at 1.0
Date: Mon, 07 Dec 2020 19:03:49 +0000
Message-ID: <105938.rc537754665@nixpkgs.nixlore.dev>
In-Reply-To: <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
References: <105938@nixpkgs.nixlore.dev> <105938.patch.9fbe8cc64b0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105938#discussion_r537754665
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/osx-cpu-temp/default.nix b/pkgs/os-specific/darwin/osx-cpu-temp/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    name = "${pname}-source";
> +    owner = "lavoiesl";
> +    repo = pname;
> +    rev = "6ec951be449badcb7fb84676bbc2c521e600e844";
> +    sha256 = "1nlibgr55bpln6jbdf8vqcp0fj9zv9343vflb7s9w0yh33fsbg9d";
> +  };
> +
> +  buildInputs = [ darwin.IOKit ];

```suggestion
  buildInputs = [ IOKit ];
```
