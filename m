From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: init at 1.6
Date: Mon, 04 Jan 2021 01:30:48 +0000
Message-ID: <108346.rc551083024@nixpkgs.nixlore.dev>
In-Reply-To: <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
References: <108346@nixpkgs.nixlore.dev> <108346.patch.9c8de43f3c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108346#discussion_r551083024
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -0,0 +1,58 @@
> [...]
> + 
> +    runHook postInstall
> +  '';
> + 
> +  meta = with stdenv.lib; {
> +    description = "Linux client for DroidCam app";
> +    homepage = "https://github.com/aramg/droidcam";
> +    license = licenses.gpl2;

`gpl2` is unclear, use `gpl2Plus` or `gpl2Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
