From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Wed, 21 Dec 2022 08:01:19 +0000
Message-ID: <206559.c1360975002@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1360975002
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The license has been changed to GPL3 in this version. See [musescore/MuseScore@`master`/LICENSE.GPL](https://github.com/musescore/MuseScore/blob/master/LICENSE.GPL?rgh-link-date=2022-12-20T23%3A37%3A55Z)

Updated license as well.

> With the big change, I wonder if people will want to keep the old version. With the massive rewrite, should the v3 go into `v3.nix` and the `default.nix` start with v4? (although upstream wanted to stay compatible as much as possible, so maybe not?)

I think this makes the update inappropriate for the releases branches. If someone in the future will feel the need for a pinned v3, they can checkout the file from before the update and create a PR themselves.
