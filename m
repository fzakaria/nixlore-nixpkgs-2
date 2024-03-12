From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] share-preview: init at 0.3.0
Date: Tue, 12 Mar 2024 17:06:02 +0000
Message-ID: <256453.rc1521836233@nixpkgs.nixlore.dev>
In-Reply-To: <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
References: <256453@nixpkgs.nixlore.dev> <256453.patch.c165a1094bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256453#discussion_r1521836233
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    description = "Test social media cards locally";
> +    longDescription = ''
> +      Preview and debug websites metadata tags for social media share
> +    '';
> +    homepage = "https://github.com/rafaelmardojai/share-preview";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ gaykitty ];
> +    platforms = platforms.all;

`mainProgram` is always needed now, despite being the same with `pname`.
