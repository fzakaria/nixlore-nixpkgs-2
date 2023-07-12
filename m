From: "davidedapelo" <davidedapelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tensorflow, tensorboard, tensorboard-data-server
Date: Wed, 12 Jul 2023 12:36:40 +0000
Message-ID: <243066.rc1261114184@nixpkgs.nixlore.dev>
In-Reply-To: <243066.rc1261103754@nixpkgs.nixlore.dev>
References: <243066@nixpkgs.nixlore.dev> <243066.rc1261103754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243066#discussion_r1261114184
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

Just tried, but it does not output the right hash code:
```
error: invalid SRI hash 'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA'
```
with no other info
