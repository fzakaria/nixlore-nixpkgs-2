From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Sun, 13 Jun 2021 07:11:48 +0000
Message-ID: <126569.rc650481555@nixpkgs.nixlore.dev>
In-Reply-To: <126569.rc650440239@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev> <126569.rc650440239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#discussion_r650481555
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/flowblade/default.nix b/pkgs/applications/video/flowblade/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Multitrack Non-Linear Video Editor";
> +    homepage = "https://github.com/jliljebl/flowblade";
> +    license = with licenses; [ gpl3Plus gpl2Plus ];

Agreed
