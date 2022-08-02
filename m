From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Tue, 02 Aug 2022 02:30:25 +0000
Message-ID: <176783.c1201944743@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1201944743
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to do something: by adding `libudev` to LD_LIBRARY_PATH, I can get it to not `SIGILL`, but now instead it just hangs... I'll keep trying but I'm not sure what it is this time.
