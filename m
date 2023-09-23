From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmd: build process compatibility with 2.101 and 2.102
Date: Sat, 23 Sep 2023 19:27:59 +0000
Message-ID: <222783.c1732393055@nixpkgs.nixlore.dev>
In-Reply-To: <222783@nixpkgs.nixlore.dev>
References: <222783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222783#issuecomment-1732393055
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/256163 has superseded this. Well, not quite, since it doesn't keep backwards compatibility unlike my work.

I'm not going to fix it right now though. Since I've been concentrating on porting OldDDerivations to Dlang-Nix, I haven't been able to keep it in sync with NixPkgs and will have to resynchronise them anyway once our two projects have been fully merged. Once I can do that, we will have backwards compatibility to 2.084 again, unless people protest.
