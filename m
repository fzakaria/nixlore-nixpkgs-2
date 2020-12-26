From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox: 84.0.1
Date: Sat, 26 Dec 2020 10:26:30 +0000
Message-ID: <107603.c751342305@nixpkgs.nixlore.dev>
In-Reply-To: <107603@nixpkgs.nixlore.dev>
References: <107603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107603#issuecomment-751342305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A firefox-wayland -A firefox -A firefox-bin -A firefox-beta-bin
/nix/store/0nk0jcxl4didqvp89g17g07qykn3hh69-firefox-84.0.1
/nix/store/inm6rfk93qw5pqi7ri38h9hsyynl59ih-firefox-84.0.1
/nix/store/mfwp4l6gdg783l65nv90yn595wixi8di-firefox-bin-84.0.1
/nix/store/v95fz27r9fp7qy9qbixfycj55lijzjm9-firefox-beta-bin-85.0b4
```
on x86_64-linux

Have been using firefox-wayland for a few hours and it LGTM.
