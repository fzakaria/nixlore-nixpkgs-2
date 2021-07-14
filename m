From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 13:13:25 +0000
Message-ID: <130105.rc669602616@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc669117720@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc669117720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669602616
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    mimeType = "x-scheme-handler/aether";
> +  };
> +
> +  meta = with lib; {
> +    description = "Peer-to-peer ephemeral public communities";
> +    homepage = "https://getaether.net/";
> +    downloadPage = "https://getaether.net/download/";
> +    license = licenses.agpl3;

If anyone knows of other cases, they can share their experience here https://github.com/jtojnar/nixpkgs-hammering/issues/118
