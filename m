From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: init at 1.2.0-825
Date: Mon, 01 Nov 2021 23:10:15 +0000
Message-ID: <103940.rc740613761@nixpkgs.nixlore.dev>
In-Reply-To: <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
References: <103940@nixpkgs.nixlore.dev> <103940.patch.eba0510e180c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103940#discussion_r740613761
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    executables = [ ];
> +  };
> +in
> +stdenvNoCC.mkDerivation {
> +  inherit pname version;
> +
> +  nativeBuildInputs = [ makeWrapper ];

This isn't used anymore
```suggestion
```
