From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unnaturalscrollwheels: init at 1.3.0
Date: Sat, 08 Jul 2023 11:21:37 +0000
Message-ID: <242073.rc1257234611@nixpkgs.nixlore.dev>
In-Reply-To: <242073.patch.43aea8aa4495@nixpkgs.nixlore.dev>
References: <242073@nixpkgs.nixlore.dev> <242073.patch.43aea8aa4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242073#discussion_r1257234611
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/unnaturalscrollwheels/default.nix b/pkgs/tools/inputmethods/unnaturalscrollwheels/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Invert scroll direction for physical scroll wheels";
> +    homepage = "https://github.com/ther0n/UnnaturalScrollWheels";
> +    license = licenses.gpl3Plus;

Looks like the licence is `gpl3Only` as there are no licence notices stating
