From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emmet-language-server: init at v2.2.0
Date: Sun, 24 Sep 2023 05:53:18 +0000
Message-ID: <255524.rc1335128514@nixpkgs.nixlore.dev>
In-Reply-To: <255524.patch.ba532691a737@nixpkgs.nixlore.dev>
References: <255524@nixpkgs.nixlore.dev> <255524.patch.ba532691a737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255524#discussion_r1335128514
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/emmet-language-server/default.nix b/pkgs/development/tools/language-servers/emmet-language-server/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A language server for emmet.io ";
> +    homepage = "https://github.com/olrtg/emmet-language-server";
> +    changelog = "https://github.com/olrtg/emmet-language-server/releases/tag/${version}";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

You should add yourself to maintainers
