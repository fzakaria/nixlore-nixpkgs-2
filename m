From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayst: init at 2020-10-12
Date: Sun, 18 Oct 2020 08:34:26 +0000
Message-ID: <100374.rc507043506@nixpkgs.nixlore.dev>
In-Reply-To: <100374.patch.31cd7cfbd166@nixpkgs.nixlore.dev>
References: <100374@nixpkgs.nixlore.dev> <100374.patch.31cd7cfbd166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100374#discussion_r507043506
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wayst/default.nix b/pkgs/applications/misc/wayst/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      GenericName=Terminal
> +      Keywords=wayst;terminal;
> +    '';
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  pname = "wayst";
> +  version = "2020-10-12";

```suggestion
  version = "unstable-2020-10-12";
```

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

(Though as to my knowledge, `unstable` is usually added to the version rather than the name.)
