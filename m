From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Fri, 25 Nov 2022 07:46:37 +0000
Message-ID: <185756.c1327119706@nixpkgs.nixlore.dev>
In-Reply-To: <185756@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#issuecomment-1327119706
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a common workaround for fixing packages marked as broken here? Trying to reproduce the unreproducible vendor issue, I didn't even manage to build once the `.go-modules` attribute:

```
shadowfox> patching sources
shadowfox> configuring
shadowfox> building
shadowfox> go: downloading github.com/gen2brain/dlgs v0.0.0-20180629122906-342edb4c68c1
shadowfox> go: downloading github.com/go-ini/ini v1.42.0
shadowfox> go: downloading github.com/mitchellh/go-homedir v1.1.0
shadowfox> go: downloading github.com/skratchdot/open-golang v0.0.0-20190402232053-79abb63cd66e
shadowfox> github.com/SrKomodo/shadowfox-updater imports
shadowfox>      github.com/gen2brain/dlgs imports
shadowfox>      github.com/gopherjs/gopherjs/js: no required module provides package github.com/gopherjs/gopherjs/js; to add it:
shadowfox>      go get github.com/gopherjs/gopherjs/js
```
