From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherhance: init at 1.6.0
Date: Sat, 23 Jul 2022 20:04:13 +0000
Message-ID: <182405.rc928160038@nixpkgs.nixlore.dev>
In-Reply-To: <182405.rc928120012@nixpkgs.nixlore.dev>
References: <182405@nixpkgs.nixlore.dev> <182405.rc928120012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182405#discussion_r928160038
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/furtherance/default.nix b/pkgs/applications/misc/furtherance/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [ dbus glib gtk4 libadwaita sqlite ];
> +
> +  enableParallelBuilding = true;
> +
> +  preInstall = ''

I'm applying the suggestions! I'm just confused about this and another one I'll comment in a bit. 

So you're suggesting in here that  i replace preInstall with postPatch = ''?
