From: "psydvl" <psydvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: cleanup
Date: Mon, 18 Apr 2022 13:57:50 +0000
Message-ID: <169136.rc852135323@nixpkgs.nixlore.dev>
In-Reply-To: <169136.patch.b587fa2897da@nixpkgs.nixlore.dev>
References: <169136@nixpkgs.nixlore.dev> <169136.patch.b587fa2897da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169136#discussion_r852135323
X-GitHub-Login: psydvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,20 +21,22 @@ in
>  python3Packages.buildPythonApplication rec {
>    pname = "bottles";
>    version = "2022.4.14-trento";
> -  sha256 = "0kjc1w8x4d6g2lx8x8isa2vnwacyjlh9lldf14wn4b118hsw85zs";
> -  # Note: Update via pkgs/applications/misc/bottles/update.py
> -  # mostly copypasted from pkgs/applications/networking/instant-messengers/telegram/tdesktop/update.py

I'd prefer keep often (each update) changing strings in one place
