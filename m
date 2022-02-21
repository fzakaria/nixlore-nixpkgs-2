From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] unigine-heaven: init at 4.0
Date: Mon, 21 Feb 2022 12:47:04 +0000
Message-ID: <161221.rc811094995@nixpkgs.nixlore.dev>
In-Reply-To: <161221.r888635175@nixpkgs.nixlore.dev>
References: <161221@nixpkgs.nixlore.dev> <161221.r888635175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161221#discussion_r811094995
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine_heaven/default.nix b/pkgs/applications/graphics/unigine_heaven/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +libXrender,
> +libXinerama, autoPatchelfHook, libGL,
> +openal
> +
> +}:
> +
> +stdenv.mkDerivation{
> +name = "Unigine_Heaven";

Convention is to not have a `name` field, but instead `pname` and `version`.
```suggestion
pname = "Unigine_Heaven";
version = "4.0";
```
