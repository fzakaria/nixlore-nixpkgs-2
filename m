From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngspice: add darwin to platforms
Date: Sun, 30 Oct 2022 14:16:02 +0000
Message-ID: <198374.rc1008872187@nixpkgs.nixlore.dev>
In-Reply-To: <198374.patch.4941d433fa77@nixpkgs.nixlore.dev>
References: <198374@nixpkgs.nixlore.dev> <198374.patch.4941d433fa77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198374#discussion_r1008872187
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/ngspice/default.nix b/pkgs/applications/science/electronics/ngspice/default.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://ngspice.sourceforge.net";
>      license = with licenses; [ "BSD" gpl2 ];
>      maintainers = with maintainers; [ bgamari rongcuid ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
