From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airwindows: init at unstable-2022-01-29
Date: Sun, 30 Jan 2022 00:43:10 +0000
Message-ID: <123954.rc795109502@nixpkgs.nixlore.dev>
In-Reply-To: <123954.rc795106534@nixpkgs.nixlore.dev>
References: <123954@nixpkgs.nixlore.dev> <123954.rc795106534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123954#discussion_r795109502
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ech2";
> +      repo = "airwindows-ports";
> +      rev = "0.4.0";
> +      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
> +    };
> +    installPhase = "cp -r . $out";
> +  };

I don't understand.
I thought you meant to remove the installPhase, but that errors out.
