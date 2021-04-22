From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrogen: 1.0.1 -> 1.0.2
Date: Thu, 22 Apr 2021 06:43:58 +0000
Message-ID: <119500.rc618122039@nixpkgs.nixlore.dev>
In-Reply-To: <119500.rc617930804@nixpkgs.nixlore.dev>
References: <119500@nixpkgs.nixlore.dev> <119500.rc617930804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119500#discussion_r618122039
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hydrogen/default.nix b/pkgs/applications/audio/hydrogen/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Advanced drum machine";
>      homepage = "http://www.hydrogen-music.org";
> -    license = licenses.gpl2;
> +    license = licenses.gpl2Only;

I actually checked what the project license was (I don't blindly merge stuffs). But I didn't understand correctly the meaning of `gpl2Only`: since Github **only** report the GPL2 license, i choose `gpl2Only`...
So, I now better understand the meaning of these attributes. Sorry for the mistake.
