From: "hardselius" <hardselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steampipe: init at 0.8.5
Date: Tue, 12 Oct 2021 21:16:35 +0000
Message-ID: <141351.rc727510715@nixpkgs.nixlore.dev>
In-Reply-To: <141351.rc727102329@nixpkgs.nixlore.dev>
References: <141351@nixpkgs.nixlore.dev> <141351.rc727102329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141351#discussion_r727510715
X-GitHub-Login: hardselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/steampipe/default.nix b/pkgs/tools/misc/steampipe/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  postInstall = ''
> +    ln -s $out/bin/steampipe $out/bin/go-task

Realized the `postInstall` is useless. Removed it.
