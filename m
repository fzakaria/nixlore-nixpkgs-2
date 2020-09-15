From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use qt515
Date: Tue, 15 Sep 2020 20:08:00 +0000
Message-ID: <97586.rc488942801@nixpkgs.nixlore.dev>
In-Reply-To: <97586.rc487842915@nixpkgs.nixlore.dev>
References: <97586@nixpkgs.nixlore.dev> <97586.rc487842915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97586#discussion_r488942801
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9,16 +9,13 @@
>  { pkgs
>  , stdenv
>  , python
> +, qt5
> +, libsForQt5

Found this just now, maestral-gui is affected (https://github.com/NixOS/nixpkgs/issues/98067). Not sure what the correct fix for this is?
