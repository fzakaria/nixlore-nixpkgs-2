From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] touchegg: 1.1.1 -> 2.0.8
Date: Sun, 25 Jul 2021 07:04:40 +0000
Message-ID: <116393.rc676096671@nixpkgs.nixlore.dev>
In-Reply-To: <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
References: <116393@nixpkgs.nixlore.dev> <116393.patch.fc1f539222bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116393#discussion_r676096671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/touchegg/default.nix b/pkgs/tools/inputmethods/touchegg/default.nix
> @@ -1,26 +1,40 @@
> [...]
> -  meta = {
> +  meta = with lib; {
>      homepage = "https://github.com/JoseExposito/touchegg";
> -    description = "Macro binding for touch surfaces";
> -    license = lib.licenses.gpl2;
> -    platforms = lib.platforms.linux;
> +    description = "Linux multi-touch gesture recognizer";
> +    license = licenses.gpl3Plus;

Missing maintainer.
