From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wget-parser: init at 2.0.0
Date: Mon, 28 Mar 2022 12:31:32 +0000
Message-ID: <165945.rc836376464@nixpkgs.nixlore.dev>
In-Reply-To: <165945.patch.a4a01902890d@nixpkgs.nixlore.dev>
References: <165945@nixpkgs.nixlore.dev> <165945.patch.a4a01902890d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165945#discussion_r836376464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wget-parser/default.nix b/pkgs/tools/networking/wget-parser/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-GSCVaW57qnXTppttX5yItLjlIS9LKj5PwXSW1j0v+7Y==";
> +  };
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +  yarnNix = ./yarn.nix;
> +
> +  postInstall = ''
> +    ln -s $out/libexec/${pname}/deps/${pname}/bin/* $out/bin/

```suggestion
    ln -s $out/libexec/wget-parser/deps/wget-parser/bin/* $out/bin/
```
