From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p julia doesnt work on osx
Date: Tue, 11 Oct 2022 13:50:01 +0000
Message-ID: <192218.c1274718010@nixpkgs.nixlore.dev>
In-Reply-To: <192218@nixpkgs.nixlore.dev>
References: <192218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192218#issuecomment-1274718010
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I see. The build process on MacOS is probably quite different from Linux. Moreover, it seems that MacOS build tries to [download libraries at build time](https://github.com/JuliaLang/julia/blob/master/doc/src/devdocs/build/macos.md), which will probably not work in Nix.

Anyway, I'm pinging @nickcao so that he is aware of your attempts. I'm not sure whether he will be able to help, though.
