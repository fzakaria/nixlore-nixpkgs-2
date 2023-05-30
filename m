From: "hoidOS" <hoidOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Tue, 30 May 2023 09:49:49 +0000
Message-ID: <234948.c1568135034@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1568135034
X-GitHub-Login: hoidOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I have changed the input to `nixpkgs-unstable` from `nixos-unstable` and the error is gone. I guess the fix is not merged yet into `nixos-unstable`.
Thanks @berberman
