From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch kills bluetooth keyboard
Date: Tue, 22 Sep 2020 12:32:42 +0000
Message-ID: <93461.c696690866@nixpkgs.nixlore.dev>
In-Reply-To: <93461@nixpkgs.nixlore.dev>
References: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461#issuecomment-696690866
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj indeed, this fixes the problem. I'd make a PR, but I can't find any other examples of X-RestartIfChanged being used in modules :-/
