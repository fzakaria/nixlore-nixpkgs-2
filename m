From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwallet is not unlocked with SDDM
Date: Sun, 01 Nov 2020 18:21:38 +0000
Message-ID: <101904.c720130794@nixpkgs.nixlore.dev>
In-Reply-To: <101904@nixpkgs.nixlore.dev>
References: <101904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101904#issuecomment-720130794
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible this may be fixed with https://github.com/NixOS/nixpkgs/pull/101369 (backport https://github.com/NixOS/nixpkgs/pull/102347 ) because IIRC before the changes there sddm didn't  the same qt version as the other plasma packages... But we need to check it..
