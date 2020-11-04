From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Wed, 04 Nov 2020 07:25:40 +0000
Message-ID: <99004.c721560155@nixpkgs.nixlore.dev>
In-Reply-To: <99004@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#issuecomment-721560155
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing the meta should not be blocked by the design of the update script. You can put the version in a separate file and not use `nix-instantiate` or whatever it is.

@AluisioASG I'm sorry this got held up, but now we have a merge conflict...

If you could please change the update script to not rely on `meta.position` and use a safer way to increment the version, it'd be great.
