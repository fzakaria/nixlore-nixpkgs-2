From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zsjed: init at 0.3
Date: Sun, 14 Feb 2021 12:08:36 +0000
Message-ID: <112959.rc575799131@nixpkgs.nixlore.dev>
In-Reply-To: <112959.rc575750883@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev> <112959.rc575750883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959#discussion_r575799131
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsjed/default.nix b/pkgs/tools/misc/zsjed/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    echo f2 >> l
> +    ../zsjed-clear l
> +    echo "a b c d e f g h i j k" > i
> +    ../zsjed-spread i l
> +    ../zsjed-collect j l
> +    cmp i j
> +    cd ..
> +    rm -rf tmp

Huh, does Nix automatically remove any temp folder created by `mktemp -d`?
