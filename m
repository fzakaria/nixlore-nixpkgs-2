From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Tue, 13 Jul 2021 21:18:28 +0000
Message-ID: <130105.rc669117720@nixpkgs.nixlore.dev>
In-Reply-To: <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.patch.8b9bd1657a9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669117720
X-GitHub-Login: SuperSandro2000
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

Do you know if the license is agpl3Only or agpl3Plus?
