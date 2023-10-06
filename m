From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Fri, 06 Oct 2023 14:19:53 +0000
Message-ID: <251795.rc1348787203@nixpkgs.nixlore.dev>
In-Reply-To: <251795.patch.5ec7f8e04bf5@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev> <251795.patch.5ec7f8e04bf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#discussion_r1348787203
X-GitHub-Login: K900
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

Do you not want to maintain this?
