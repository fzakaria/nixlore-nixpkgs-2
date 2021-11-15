From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: web interface doesn't work
Date: Mon, 15 Nov 2021 19:51:38 +0000
Message-ID: <145116.c969263248@nixpkgs.nixlore.dev>
In-Reply-To: <145116@nixpkgs.nixlore.dev>
References: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116#issuecomment-969263248
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@azazel75 I can confirm that this issue only occurs when using `kodi.withPackages` for me. I think it might help to determine what revision of nixpkgs introduced this regression, unless someone wants to actually dig into the `kodi` source code a bit.

HINT: I did very briefly dig into the code and it wasn't the most pleasant experience I've recently had :smile: Would need to run through the code with `gdb` to get a clear picture of exactly where the problem is.
