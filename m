From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p7zip fails to cross-compile to mingw
Date: Mon, 10 Oct 2022 14:15:58 +0000
Message-ID: <195366.c1273384824@nixpkgs.nixlore.dev>
In-Reply-To: <195366@nixpkgs.nixlore.dev>
References: <195366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195366#issuecomment-1273384824
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mingw isn't a marked as a supported target within nixpkgs so we wouldn't expect this to work & this is a request to support it.

As a note does https://github.com/jinfeihan57/p7zip actually support cross compiling to mingw? I'm not seeing many mentions there
The only mention I've found is a closed PR that says it adds "Can build mingw edition on Linux"
https://github.com/jinfeihan57/p7zip/pull/172

I'm thinking this requires upstream changes first
