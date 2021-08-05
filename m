From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] programs/calls: init
Date: Thu, 05 Aug 2021 22:20:30 +0000
Message-ID: <131695.rc683823074@nixpkgs.nixlore.dev>
In-Reply-To: <131695.patch.5d0bd88cdd7a@nixpkgs.nixlore.dev>
References: <131695@nixpkgs.nixlore.dev> <131695.patch.5d0bd88cdd7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131695#discussion_r683823074
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -94,6 +94,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "A phone dialer and call handler";
> +    longDescription = "GNOME Calls is a phone dialer and call handler. `programs.calls` is recommended.";

Maybe try to be more descriptive that it is a NixOS option and it needs to be set to true.
