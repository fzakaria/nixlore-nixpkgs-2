From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Mon, 11 Apr 2022 20:33:22 +0000
Message-ID: <168288.rc847712892@nixpkgs.nixlore.dev>
In-Reply-To: <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r847712892
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -43,30 +33,16 @@ let
> [...]
> -
>    format = "other";
>  
> -  # Make bind address configurable
> -  postPatch = ''
> -    substituteInPlace gunicorn.conf.py --replace "bind = '0.0.0.0:8000'" ""
> -  '';
> -

Was this removed on purpose? I think the address is fixed to `0.0.0.0` by default
