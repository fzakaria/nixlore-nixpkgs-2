From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libressl: netcat doesn't work on macos
Date: Fri, 05 Nov 2021 19:21:23 +0000
Message-ID: <101601.c962158071@nixpkgs.nixlore.dev>
In-Reply-To: <101601@nixpkgs.nixlore.dev>
References: <101601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101601#issuecomment-962158071
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If somebody running across this issue needs a work-around: you can use `pkgs.netcat-gnu` instead of `pkgs.netcat`.  `pkgs.netcat-gnu` works on macOS
