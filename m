From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-{web,desktop}: 1.7.31 -> 1.7.33
Date: Sun, 25 Jul 2021 16:29:46 +0000
Message-ID: <131217.rc676170531@nixpkgs.nixlore.dev>
In-Reply-To: <131217.patch.b856b1954091@nixpkgs.nixlore.dev>
References: <131217@nixpkgs.nixlore.dev> <131217.patch.b856b1954091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131217#discussion_r676170531
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -24,6 +24,17 @@ in mkYarnPackage rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  buildPhase = ''

For posterity, it would be helpful to have a comment here why this is needed.
