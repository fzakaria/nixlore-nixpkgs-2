From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrrtest: init at 2.1.0
Date: Sun, 06 Aug 2023 23:06:05 +0000
Message-ID: <247396.rc1285273361@nixpkgs.nixlore.dev>
In-Reply-To: <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
References: <247396@nixpkgs.nixlore.dev> <247396.patch.5308e6abeefb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247396#discussion_r1285273361
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vrrtest/default.nix b/pkgs/tools/video/vrrtest/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dm444 -t $out/share/ vrrtest.love
> +    makeWrapper ${love}/bin/love $out/bin/vrrtest \
> +      --add-flags $out/share/vrrtest.love
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "vrrtest";

Put this in alphabetical order.
