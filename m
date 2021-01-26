From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] masscan: 1.3.0 -> 1.3.1
Date: Tue, 26 Jan 2021 22:33:32 +0000
Message-ID: <110894.rc564880178@nixpkgs.nixlore.dev>
In-Reply-To: <110894.patch.7072a7efd81a@nixpkgs.nixlore.dev>
References: <110894@nixpkgs.nixlore.dev> <110894.patch.7072a7efd81a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110894#discussion_r564880178
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
> @@ -34,9 +34,10 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "Fast scan of the Internet";
> -    homepage    = "https://github.com/robertdavidgraham/masscan";
> -    license     = licenses.agpl3;
> -    platforms   = platforms.unix;
> +    homepage = "https://github.com/robertdavidgraham/masscan";
> +    changelog = "https://github.com/robertdavidgraham/masscan/releases/tag/${version}";
> +    license = licenses.agpl3;

agpl3Plus or agpl3Only?
