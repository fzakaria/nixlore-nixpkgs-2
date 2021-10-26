From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: init at 4.4.5
Date: Tue, 26 Oct 2021 09:31:31 +0000
Message-ID: <142885.rc736338520@nixpkgs.nixlore.dev>
In-Reply-To: <142885.patch.7debd6df3a80@nixpkgs.nixlore.dev>
References: <142885@nixpkgs.nixlore.dev> <142885.patch.7debd6df3a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142885#discussion_r736338520
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/whalebird \
> +      --add-flags $out/opt/Whalebird/resources/app.asar
> +  '';
> +
> +  meta = with lib; {
> +    description = "Electron based Mastodon, Pleroma and Misskey client for Windows, Mac and Linux";
> +    homepage = "whalebird.social";

Missing protocol.
