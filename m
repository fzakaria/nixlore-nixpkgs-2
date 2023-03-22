From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst: init at 22-03-21-2
Date: Wed, 22 Mar 2023 19:27:11 +0000
Message-ID: <222437.rc1145306359@nixpkgs.nixlore.dev>
In-Reply-To: <222437.rc1145304394@nixpkgs.nixlore.dev>
References: <222437@nixpkgs.nixlore.dev> <222437.rc1145304394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222437#discussion_r1145306359
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/typst/default.nix b/pkgs/tools/typesetting/typst/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  # the build script tries to get the revision using git
> +  # which overwrites the environment variable set below
> +  postPatch = ''
> +    rm cli/build.rs
> +  '';
> +
> +  # git rivision used for `--version`

lmao I needed more sleep
