From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yx: init at 1.0.0
Date: Wed, 30 Aug 2023 16:16:49 +0000
Message-ID: <252375.rc1310523788@nixpkgs.nixlore.dev>
In-Reply-To: <252375.patch.5681d9ecbc07@nixpkgs.nixlore.dev>
References: <252375@nixpkgs.nixlore.dev> <252375.patch.5681d9ecbc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252375#discussion_r1310523788
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/yx/default.nix b/pkgs/tools/text/yx/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  buildInputs = [ libyaml ];
> +
> +  meta = with lib; {
> +    description = "YAML Data Extraction Tool";
> +    homepage = "https://gitlab.com/tomalok/yx";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ twz123 ];

Can you add `mainProgram = "yx";`?
