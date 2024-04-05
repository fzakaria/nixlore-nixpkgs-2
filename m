From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] share-preview: init at 0.3.0
Date: Fri, 05 Apr 2024 14:03:26 +0000
Message-ID: <256453.rc1553718103@nixpkgs.nixlore.dev>
In-Reply-To: <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
References: <256453@nixpkgs.nixlore.dev> <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256453#discussion_r1553718103
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rafaelmardojai";
> +    repo = "share-preview";
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-CsnWQxE2r+uWwuEzHpY/lpWS5i8OXvhRKvy2HzqnQ5U=";
> +  };
> +
> +  buildPhase = ''

Should not be needed
