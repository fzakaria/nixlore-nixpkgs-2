From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Xtreme-Download-Manager: init at 7.2.11
Date: Wed, 02 Sep 2020 10:41:28 +0000
Message-ID: <96861.rc481972800@nixpkgs.nixlore.dev>
In-Reply-To: <96861.rc481150281@nixpkgs.nixlore.dev>
References: <96861@nixpkgs.nixlore.dev> <96861.rc481150281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96861#discussion_r481972800
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xtreme-download-manager/default.nix b/pkgs/applications/networking/xtreme-download-manager/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  name = "${pname}-${version}";
> +  src = source;
> +
> +  postUnpack = ''
> +    mv source/app .
> +    rm -rf source/*
> +    mv app/* source
> +  '';

That's right, don't know why I didn't thought of it. Fixed.
