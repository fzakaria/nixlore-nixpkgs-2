From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffcast: fix cross-compilation
Date: Tue, 21 Jun 2022 20:02:22 +0000
Message-ID: <178351.rc903018657@nixpkgs.nixlore.dev>
In-Reply-To: <178351.patch.164780329f02@nixpkgs.nixlore.dev>
References: <178351@nixpkgs.nixlore.dev> <178351.patch.164780329f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178351#discussion_r903018657
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xrectsel/default.nix b/pkgs/tools/X11/xrectsel/default.nix
> @@ -5,24 +5,20 @@ stdenv.mkDerivation rec {
>    version = "0.3.2";
>  
>    src = fetchFromGitHub {
> -    owner = "lolilolicon";
> -    repo = "xrectsel";
> +    owner = "ropery";
> +    repo = pname;

Generally I prefer to not do this to allow for (the very rare but still useful option of) overriding the pname.
