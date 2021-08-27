From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: allow users to change configuration via /etc
Date: Fri, 27 Aug 2021 11:16:43 +0000
Message-ID: <134123.rc697360725@nixpkgs.nixlore.dev>
In-Reply-To: <134123.rc693359796@nixpkgs.nixlore.dev>
References: <134123@nixpkgs.nixlore.dev> <134123.rc693359796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134123#discussion_r697360725
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ofono/default.nix b/pkgs/tools/networking/ofono/default.nix
> @@ -46,6 +46,10 @@ stdenv.mkDerivation rec {
>      "--enable-external-ell"
>    ];
>  
> +  installFlags = [
> +    "SYSCONFDIR=${placeholder "out"}/etc"
> +  ];
> +
>    postInstall = ''

Thanks, confirmed built binary and it looks good to me
