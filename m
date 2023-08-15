From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-sign: init at unstable-2022-08-08
Date: Tue, 15 Aug 2023 21:17:14 +0000
Message-ID: <248478.rc1295124221@nixpkgs.nixlore.dev>
In-Reply-To: <248478.rc1294858785@nixpkgs.nixlore.dev>
References: <248478@nixpkgs.nixlore.dev> <248478.rc1294858785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248478#discussion_r1295124221
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pdf-sign/default.nix b/pkgs/tools/graphics/pdf-sign/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      pdfinfo = "${poppler_utils}/bin/pdfinfo";
> +      mv = "${coreutils}/bin/mv";
> +    })
> +  ];
> +
> +  buildInputs = [ python-env ];
> +
> +  installPhase = ''

Sorry, I always forget to do this :sweat_smile:
