From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mcomix3: init at 20201123
Date: Wed, 25 Nov 2020 21:21:04 +0000
Message-ID: <104908.rc530648399@nixpkgs.nixlore.dev>
In-Reply-To: <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
References: <104908@nixpkgs.nixlore.dev> <104908.patch.a94fd94d5c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104908#discussion_r530648399
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mcomix3/default.nix b/pkgs/applications/graphics/mcomix3/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +        cp $folder/mimetypes/application-x-cbt.png $folder/mimetypes/application-x-cbr.png
> +        cp $folder/mimetypes/application-x-cbt.png $folder/mimetypes/application-x-cbz.png
> +    done
> +  '';
> +
> +  # real pytests seem to be broken upstream
> +  checkPhase = ''
> +    $out/bin/comicthump --help > /dev/null

Why the name is `comicthump` and not `comicthumb`?
