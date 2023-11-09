From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coffeegrindsize: init at unstable-2021-04-20
Date: Thu, 09 Nov 2023 07:41:37 +0000
Message-ID: <257017.rc1387598094@nixpkgs.nixlore.dev>
In-Reply-To: <257017.r1721884436@nixpkgs.nixlore.dev>
References: <257017@nixpkgs.nixlore.dev> <257017.r1721884436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257017#discussion_r1387598094
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coffeegrindsize/default.nix b/pkgs/applications/misc/coffeegrindsize/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Detects the individual coffee grounds in a white-background picture to determine particle size distribution";
> +    mainProgram = "coffeegrindsize";
> +    homepage = "https://github.com/jgagneastro/coffeegrindsize";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ t4ccer ];
> +    platforms = platforms.linux;

Does tkinter not run on Mac? Or is there some other reason for the platform limitation?
