From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Wed, 25 Oct 2023 16:16:31 +0000
Message-ID: <251795.rc1372020726@nixpkgs.nixlore.dev>
In-Reply-To: <251795.rc1348787203@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.rc1348787203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1372020726
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vinegar/default.nix b/pkgs/games/vinegar/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [ makeWrapper ];
> +  meta = with lib; {
> +    description = "An open-source, minimal, configurable, fast bootstrapper for running Roblox on Linux";
> +    homepage = "https://github.com/vinegarhq/vinegar";
> +    changelog = "https://github.com/vinegarhq/vinegar/releases/tag/v${version}";
> +    mainProgram = "vinegar";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

@YoshiRulz Did you add yourself to lib.maintainers?
