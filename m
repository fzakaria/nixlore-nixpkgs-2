From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selectdefaultapplication: init at unstable-2021-08-12
Date: Sat, 28 May 2022 13:14:24 +0000
Message-ID: <174354.rc884133809@nixpkgs.nixlore.dev>
In-Reply-To: <174354.patch.a3c07319800c@nixpkgs.nixlore.dev>
References: <174354@nixpkgs.nixlore.dev> <174354.patch.a3c07319800c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174354#discussion_r884133809
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/selectdefaultapplication/default.nix b/pkgs/applications/misc/selectdefaultapplication/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "c752df6ba8caceeef54bcf6527f1bccc2ca8202a";
> +    sha256 = "C/70xpt6RoQNIlAjSJhOCyheolK4Xp6RiSZmeqMP4fw=";
> +  };
> +
> +  nativeBuildInputs = [
> +    qmake
> +    qtbase
> +  ];

```suggestion
  nativeBuildInputs = [ qmake ];
  buildInputs = [ qtbase ];
```
