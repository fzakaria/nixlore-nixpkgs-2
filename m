From: "davidedapelo" <davidedapelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow, tensorboard, tensorboard-data-server
Date: Tue, 25 Jul 2023 10:20:47 +0000
Message-ID: <243066.rc1273321780@nixpkgs.nixlore.dev>
In-Reply-To: <243066.rc1261103754@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev> <243066.rc1261103754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066#discussion_r1273321780
X-GitHub-Login: davidedapelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -98,7 +98,7 @@ let
>  
>    tfFeature = x: if x then "1" else "0";
>  
> -  version = "2.11.1";

I do not have much choice, that's the package I need.
I rewrote the history.
Now, on the issue above - it seems it is trying to downlod from a couple of links that do not exist. Does anyone know how to get to the lines generating that instruction? A simple `grep -r` with the commit code across the whole `nixpkgs` does not return anything
