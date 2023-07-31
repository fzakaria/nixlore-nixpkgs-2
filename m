From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Mon, 31 Jul 2023 15:58:07 +0000
Message-ID: <223554.rc1279527605@nixpkgs.nixlore.dev>
In-Reply-To: <223554.rc1215596811@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.rc1215596811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1279527605
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fast and beautiful note-taking app";
> +    homepage = "https://www.get-notes.com";
> +    downloadPage = "https://github.com/nuttyartist/notes";
> +    license = licenses.mpl20;
> +    platforms = platforms.linux;

I think it's easy to fix, i'll check when I'm back in front of a laptop.

In the meantime, have you tried using `nix-init` ?
