From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: init at 1.7.2
Date: Thu, 28 May 2020 20:34:13 +0000
Message-ID: <89118.c635592240@nixpkgs.nixlore.dev>
In-Reply-To: <89118@nixpkgs.nixlore.dev>
References: <89118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89118#issuecomment-635592240
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a nifty line you can keep for if you get it building from source: `repo = builtins.replaceStrings ["-"] ["_"] pname;`
(or you can put it in the `fetchurl` string)

---

or it might be useless, as it might be better to package it as `deadd-notification-center` as that's what it's referred to in the README a lot and on the [AUR](https://aur.archlinux.org/packages/deadd-notification-center)
