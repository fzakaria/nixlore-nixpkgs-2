From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa-demos: 8.4.0 -> 8.5.0
Date: Mon, 11 Jul 2022 19:43:19 +0000
Message-ID: <181090.r1034841382@nixpkgs.nixlore.dev>
In-Reply-To: <181090@nixpkgs.nixlore.dev>
References: <181090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181090#pullrequestreview-1034841382
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At least these programs worked in 8.4.0 but fail to find their data files in 8.5.0:

`copypix`, `dissolve`, `drawpix`, `engine`, `fbo_firecube`, `fire`, `geartrain`, `gloss`, `ipers`, `isosurf`, `lodbias`, `multiarb`, `projtex`, `readpix`, `reflect`, `teapot`, `terrain`, `texcyl`, `textures`, `tunnel`, `tunnel2`, `winpos`.

The error message suggests that some path variable is misconfigured with a missing trailing slash (and perhaps needs to be absolute).

```
Couldn't read share/mesa-demosarch.rgb
```
