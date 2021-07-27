From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/{X11/video/virtualization} replace name with pname&version
Date: Tue, 27 Jul 2021 14:16:14 +0000
Message-ID: <131688.c887550784@nixpkgs.nixlore.dev>
In-Reply-To: <131688@nixpkgs.nixlore.dev>
References: <131688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131688#issuecomment-887550784
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: syntax error, unexpected DOLLAR_CURLY

       at /home/siraben/.cache/nixpkgs-review/pr-131688/nixpkgs/pkgs/tools/text/convertlit/default.nix:8:50:

            7|   src = fetchzip {
            8|     url = "http://www.convertlit.com/convertlit${${lib.replaceStrings ["."] [""] version}}src.zip";
             |                                                  ^
            9|     sha256 = "182nsin7qscgbw2h92m0zadh3h8q410h5cza6v486yjfvla3dxjx";

       … while evaluating 'makeOverridable'

```
