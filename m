From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiramisu: 1.0 -> unstable-2021-05-20
Date: Sat, 22 May 2021 15:53:48 +0000
Message-ID: <123703.rc637419591@nixpkgs.nixlore.dev>
In-Reply-To: <123703.rc635636386@nixpkgs.nixlore.dev>
References: <123703@nixpkgs.nixlore.dev> <123703.rc635636386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123703#discussion_r637419591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tiramisu/default.nix b/pkgs/applications/misc/tiramisu/default.nix
> @@ -24,13 +20,13 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Desktop notifications, the UNIX way";
>      longDescription = ''
> -    tiramisu is a notification daemon based on dunst that outputs notifications
> -    to STDOUT in order to allow the user to process notifications any way they
> -    prefer.
> +      tiramisu is a notification daemon based on dunst that outputs notifications

Not really. It shouldn't be to long.
