From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: init at 3.88.4
Date: Fri, 01 Oct 2021 13:32:53 +0000
Message-ID: <139454.c932232069@nixpkgs.nixlore.dev>
In-Reply-To: <139454@nixpkgs.nixlore.dev>
References: <139454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139454#issuecomment-932232069
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > It is it a bit troubling that such a security-sensitive application cannot be built properly from source though. Did you report the issue upstream?

Honestly I haven't had the time to do a thorough analysis of the issue. When I tried to use `node2nix`, the only thing I did was comparing the error and seeing the `package.json` of the project, to see if it was something I could fix, but the library having the issue was not listed there. I'd rather pinpoint to the exact issue to avoid getting an immediate closed issue there.

Also, as I'm also trying to port other JS based projects to NixOS (like `vdhcoapp`), someone provided other options to try building them,  besides `node2nix`. I hope I can get it done this weekend.
