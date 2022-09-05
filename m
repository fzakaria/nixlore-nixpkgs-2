From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todo: init at 2.4
Date: Mon, 05 Sep 2022 12:25:10 +0000
Message-ID: <164045.rc962851773@nixpkgs.nixlore.dev>
In-Reply-To: <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
References: <164045@nixpkgs.nixlore.dev> <164045.patch.89534942b4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164045#discussion_r962851773
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/todo/default.nix b/pkgs/tools/misc/todo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mv $out/bin/todo-bin $out/bin/todo
> +  '';
> +  meta = with lib; {
> +    description = "Simple todo cli program written in rust";
> +    homepage = "https://github.com/sioodmy/todo";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ sioodmy ];
> +    mainProgram = "todo";

`todo` is already the default for `mainProgram` so this line can be removed
