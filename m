From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Sun, 12 Jun 2022 22:34:40 +0000
Message-ID: <177358.rc895242362@nixpkgs.nixlore.dev>
In-Reply-To: <177358.rc895102719@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.rc895102719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r895242362
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,81 @@
> [...]
>    buildInputs = [
>      ffmpeg
>    ];
>  
>    checkInputs = with python3Packages; [
> -    pytestCheckHook
>      mock
> +    pytest

I remember having problems with pytestCheckHook but it seems to work fine now, changed.
