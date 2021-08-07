From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/calls: init
Date: Sat, 07 Aug 2021 05:08:05 +0000
Message-ID: <131695.rc684585190@nixpkgs.nixlore.dev>
In-Reply-To: <131695.rc683823074@nixpkgs.nixlore.dev>
References: <131695@nixpkgs.nixlore.dev> <131695.rc683823074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131695#discussion_r684585190
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A phone dialer and call handler";
> +    longDescription = "GNOME Calls is a phone dialer and call handler. `programs.calls` is recommended.";

Done.
