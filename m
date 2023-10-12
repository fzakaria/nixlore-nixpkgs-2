From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Thu, 12 Oct 2023 05:38:56 +0000
Message-ID: <251795.rc1356078924@nixpkgs.nixlore.dev>
In-Reply-To: <251795.rc1348787203@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.rc1348787203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1356078924
X-GitHub-Login: YoshiRulz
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

You can put my name down if you'd like, just give me a moment to add myself to `lib.maintainers` because I don't think I have yet.
