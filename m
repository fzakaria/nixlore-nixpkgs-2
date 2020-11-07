From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamspeak_client: 3.5.3 -> 3.5.6
Date: Sat, 07 Nov 2020 18:09:49 +0000
Message-ID: <103084.rc519202818@nixpkgs.nixlore.dev>
In-Reply-To: <103084.rc519189886@nixpkgs.nixlore.dev>
References: <103084@nixpkgs.nixlore.dev> <103084.rc519189886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103084#discussion_r519202818
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
> @@ -99,15 +99,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  meta = {
> +  meta = with stdenv.lib; {
>      description = "The TeamSpeak voice communication tool";
>      homepage = "https://teamspeak.com/";
>      license = {
>        fullName = "Teamspeak client license";
>        url = "http://sales.teamspeakusa.com/licensing.php";

Updated. Originally I'd planned to just take the license out of the archive and bundle it in the repo, but it turns out it's the same as the T&Cs on their website.
