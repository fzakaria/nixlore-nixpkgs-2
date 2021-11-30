From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ares: init at 126
Date: Tue, 30 Nov 2021 19:20:00 +0000
Message-ID: <146443.rc759589010@nixpkgs.nixlore.dev>
In-Reply-To: <146443.rc758689728@nixpkgs.nixlore.dev>
References: <146443@nixpkgs.nixlore.dev> <146443.rc758689728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146443#discussion_r759589010
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ares/default.nix b/pkgs/misc/emulators/ares/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://ares.dev";
> +    description = "Open-source multi-system emulator with a focus on accuracy and preservation";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ Madouura ];

This PR depends on #145199 for that.
