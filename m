From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seer: init at 1.7
Date: Fri, 15 Jul 2022 08:04:52 +0000
Message-ID: <181470.rc921919515@nixpkgs.nixlore.dev>
In-Reply-To: <181470.rc921712139@nixpkgs.nixlore.dev>
References: <181470@nixpkgs.nixlore.dev> <181470.rc921712139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181470#discussion_r921919515
X-GitHub-Login: foolnotion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/seer/default.nix b/pkgs/development/tools/misc/seer/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  buildInputs = [ qtbase qtcharts ];
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  meta = with lib; {
> +    description = "A Qt gui frontend for GDB";
> +    homepage = "https://github.com/epasveer/seer";
> +    license = licenses.gpl3;

Yes, I think this should be `gpl3Only` as far as I can tell from the license file.
