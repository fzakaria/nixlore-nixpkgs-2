From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coder: fix web frontend building
Date: Sat, 12 Nov 2022 09:11:48 +0000
Message-ID: <197613.rc1020728246@nixpkgs.nixlore.dev>
In-Reply-To: <197613.rc1020677211@nixpkgs.nixlore.dev>
References: <197613@nixpkgs.nixlore.dev> <197613.rc1020677211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197613#discussion_r1020728246
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coder/default.nix b/pkgs/applications/misc/coder/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --bash <($out/bin/coder completion bash) \
> +      --zsh <($out/bin/coder completion zsh)
> +
> +    wrapProgram $out/bin/coder --prefix PATH : ${lib.makeBinPath [ pkgs.terraform ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "Software development on any infrastructure";

Will add it to longDescription
