From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Fri, 13 Jan 2023 19:21:32 +0000
Message-ID: <209733.rc1069918955@nixpkgs.nixlore.dev>
In-Reply-To: <209733.rc1069712343@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.rc1069712343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1069918955
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = {
> +    lib.description = "A codeplug programming tool for DMR radios";
> +    lib.homepage = "https://dm3mat.darc.de/qdmr/";
> +    lib.license = lib.licenses.gpl3;
> +    lib.maintainers = [ lib.maintainers.janik ];
> +    lib.mainProgram = "qdmr";

You can also ask for clarification upstream, they might be more knowledgeable about this.
