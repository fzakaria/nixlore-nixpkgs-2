From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 14:04:18 +0000
Message-ID: <113731.rc580273063@nixpkgs.nixlore.dev>
In-Reply-To: <113731.rc580258009@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev> <113731.rc580258009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#discussion_r580273063
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -48,7 +50,9 @@ mkDerivation rec {
> [...]
>      qtquickcontrols2
>      qtgraphicaleffects
> +    qtwebsockets
>      sqlite
> +    libsecret
>    ];
>  
>    qtWrapperArgs = [

It worked, I'll make the other adjustments.
