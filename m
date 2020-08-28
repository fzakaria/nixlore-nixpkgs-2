From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-5.9.0-rc2: NixOS stage1 boot does not recognize disk
Date: Fri, 28 Aug 2020 06:45:45 +0000
Message-ID: <96466.c682358639@nixpkgs.nixlore.dev>
In-Reply-To: <96466@nixpkgs.nixlore.dev>
References: <96466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96466#issuecomment-682358639
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's usually worth it to start a bisect

Makes sense, doing that now.

It's pretty time-consuming since 'nixos-rebuild switch' starts the build from scratch each time, but that's probably still the easiest way to do it?
