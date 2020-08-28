From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGoModule/buildGoPackage: Remove go references from lib,libexec
Date: Fri, 28 Aug 2020 12:13:50 +0000
Message-ID: <96538.c682491846@nixpkgs.nixlore.dev>
In-Reply-To: <96538@nixpkgs.nixlore.dev>
References: <96538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96538#issuecomment-682491846
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're doing this we may as well do `sbin` and `lib`.

I checked `sbin` but it is already moved in fixupPhase to `bin`, so I left it. I added `lib`
