From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum: 4.1.1 -> 4.1.2
Date: Mon, 26 Apr 2021 17:15:54 +0000
Message-ID: <120751.rc620494004@nixpkgs.nixlore.dev>
In-Reply-To: <120751.rc620479755@nixpkgs.nixlore.dev>
References: <120751@nixpkgs.nixlore.dev> <120751.rc620479755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120751#discussion_r620494004
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -68,7 +68,14 @@ python3.pkgs.buildPythonApplication {
>      attrs
>      bitstring
>      cryptography
> -    dnspython

Reading the releases notes, it seems they keep backwards compatibility, so I included the patch.
