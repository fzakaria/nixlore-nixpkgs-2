From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitit: remove
Date: Mon, 03 Apr 2023 11:17:14 +0000
Message-ID: <224460.rc1155824225@nixpkgs.nixlore.dev>
In-Reply-To: <224460.patch.4f2152215a66@nixpkgs.nixlore.dev>
References: <224460@nixpkgs.nixlore.dev> <224460.patch.4f2152215a66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224460#discussion_r1155824225
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -233,7 +233,7 @@ in
>        # nix-serve = 199; # unused, removed 2020-12-12
>        #tvheadend = 200; # dynamically allocated as of 2021-09-18
>        uwsgi = 201;
> -      gitit = 202;
> +      # gitit = 202; # unused, module was removed

let's not forget to put the date for the removal
