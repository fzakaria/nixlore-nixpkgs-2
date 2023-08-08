From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Tue, 08 Aug 2023 15:53:49 +0000
Message-ID: <247306.rc1287323340@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167833@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1287323340
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
> @@ -17,17 +19,24 @@ buildPythonPackage rec {
>      hash = "sha256-UlsI9jjVz2EV32zNgY5aASmM0jCy2skcj/LmSZ0Ydl0=";
>    };
>  
> +  patches = [

Thanks for reviewing, guys! I'll change this patch to a substituteInPlace or sed.

I do tend to submit even these minor changes upstream and then pull them in as patches as a form of documentation. If a conflict occurs, I figure it's a good thing since it calls to attention that something changed. I understand opinions can differ here :)
