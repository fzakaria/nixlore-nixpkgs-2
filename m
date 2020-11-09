From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tree-sitter: 0.17.1 -> 0.17.3; run make install
Date: Mon, 09 Nov 2020 12:07:53 +0000
Message-ID: <102763.rc519759952@nixpkgs.nixlore.dev>
In-Reply-To: <102763.patch.aea7f1b5401c@nixpkgs.nixlore.dev>
References: <102763@nixpkgs.nixlore.dev> <102763.patch.aea7f1b5401c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102763#discussion_r519759952
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -286,6 +286,8 @@ in {
>  
>    libexecinfo = super.libexecinfo.override { enableShared = false; };
>  
> +  tree-sitter = super.tree-sitter.override { static = true; };

Is this right?
