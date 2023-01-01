From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: 2.0.3-543 -> 3.0.0-565
Date: Sun, 01 Jan 2023 10:28:44 +0000
Message-ID: <208321.rc1059733969@nixpkgs.nixlore.dev>
In-Reply-To: <208321.rc1059683470@nixpkgs.nixlore.dev>
References: <208321@nixpkgs.nixlore.dev> <208321.rc1059683470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208321#discussion_r1059733969
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/default.nix b/pkgs/applications/networking/instant-messengers/qq/default.nix
> @@ -67,28 +67,18 @@ stdenv.mkDerivation {
> [...]
>  
> -    mkdir -p "$out/bin"
> -    ln -s "$out/opt/QQ/qq" "$out/bin/qq"
>      runHook postInstall
>    '';
>  
> -  desktopItems = [
> -    (makeDesktopItem {

Done.
