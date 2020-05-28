From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airwindows: init at unstable-2020-08-24
Date: Thu, 28 May 2020 09:30:43 +0000
Message-ID: <89084.rc431704408@nixpkgs.nixlore.dev>
In-Reply-To: <89084.rc431676581@nixpkgs.nixlore.dev>
References: <89084@nixpkgs.nixlore.dev> <89084.rc431676581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89084#discussion_r431704408
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/airwindows/default.nix b/pkgs/applications/audio/airwindows/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "ech2";
> +      repo = "airwindows-ports";
> +      rev = "0.4.0";
> +      sha256 = "1ya4qbc63sb52nzisdapsydrnnpqnjsl5kgxibbr3dxf32474g89";
> +    };
> +    installPhase = "cp -r . $out";
> +  };

Thanks for the feedback, I'm working on it.
I think you mean line 23, in vst-sdk, right?
