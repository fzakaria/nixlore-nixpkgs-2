From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: install default config
Date: Fri, 23 Sep 2022 15:48:59 +0000
Message-ID: <172896.c1256381107@nixpkgs.nixlore.dev>
In-Reply-To: <172896@nixpkgs.nixlore.dev>
References: <172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172896#issuecomment-1256381107
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That change makes proxychains can't find config made by `programs.proxychains.proxies`. Would you consider fix it?

This could probably be solved by wrapping the executable in the module.
