From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] furnace: init at 0.5.6
Date: Mon, 07 Feb 2022 16:00:49 +0000
Message-ID: <158229.rc800807456@nixpkgs.nixlore.dev>
In-Reply-To: <158229.rc800800067@nixpkgs.nixlore.dev>
References: <158229@nixpkgs.nixlore.dev> <158229.rc800800067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158229#discussion_r800807456
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/furnace/default.nix b/pkgs/applications/audio/furnace/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +
> +  meta = with lib; {
> +    description = "Multi-system chiptune tracker compatible with DefleMask modules";
> +    inherit (src.meta) homepage;
> +    license = with licenses; [ gpl2Plus ];

I asked the developer about it.

![Bildschirmfoto von 2022-02-07 16-58-39](https://user-images.githubusercontent.com/23431373/152824392-d7158dbc-9b31-4142-ad22-f2bb40ea0716.png)

![Bildschirmfoto von 2022-02-07 17-00-25](https://user-images.githubusercontent.com/23431373/152824532-622582ec-02c9-4792-988f-b68e7c25b877.png)
