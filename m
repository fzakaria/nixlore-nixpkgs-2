From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dspdfviewer: init at 1.15.1
Date: Wed, 18 Oct 2023 21:33:54 +0000
Message-ID: <221152.rc1364565586@nixpkgs.nixlore.dev>
In-Reply-To: <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
References: <221152@nixpkgs.nixlore.dev> <221152.patch.c3c8d99c58c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221152#discussion_r1364565586
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/dspdfviewer/default.nix b/pkgs/applications/office/dspdfviewer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "dannyedel";
> +    repo = "dspdfviewer";
> +    rev = "v${version}";
> +    hash = "sha256-NDjbr7kWQP1OkikveLWlGCZzJUF0u1+dnzaeE32MK1g=";
> +  };
> +
> +  cmakeFlags = [
> +    "-DDCMAKE_BUILD_TYPE=Release"

Isn't this set by default? By `cmake.setupHook`? Also, is there a typo here?
