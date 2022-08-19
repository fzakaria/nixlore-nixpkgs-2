From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: init at 0.0-2172-g238b6df6
Date: Fri, 19 Aug 2022 17:11:05 +0000
Message-ID: <186224.rc950408810@nixpkgs.nixlore.dev>
In-Reply-To: <186224.rc950131314@nixpkgs.nixlore.dev>
References: <186224@nixpkgs.nixlore.dev> <186224.rc950131314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186224#discussion_r950408810
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/verible/default.nix b/pkgs/development/tools/verible/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    flex       # We use local flex and bison as WORKSPACE sources fail
> +    bison      # .. to compile with newer glibc
> +    python3
> +  ];
> +
> +  preBuild = ''

Done.
The WORKSPACE file needs to be patched, I now added a comment above in the patch section to clarify why that is needed.
