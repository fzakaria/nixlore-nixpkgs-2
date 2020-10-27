From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fasmg: init at j27m
Date: Tue, 27 Oct 2020 19:07:39 +0000
Message-ID: <101868.rc512956037@nixpkgs.nixlore.dev>
In-Reply-To: <101868@nixpkgs.nixlore.dev>
References: <101868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101868#discussion_r512956037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fasmg/bin.nix b/pkgs/development/compilers/fasmg/bin.nix
> @@ -0,0 +1,26 @@
> +{ stdenvNoCC, fetchzip }:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fasmg-bin";
> +
> +  version = "j27m";

```suggestion
  pname = "fasmg-bin";
  version = "j27m";
```
