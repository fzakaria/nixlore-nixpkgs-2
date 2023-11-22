From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Wed, 22 Nov 2023 02:30:18 +0000
Message-ID: <220616.c1821992495@nixpkgs.nixlore.dev>
In-Reply-To: <220616@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#issuecomment-1821992495
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone following this PR. Sorry for taking this long. As it turns out, the source code for bot daemon and CLI client is available and GPL-licensed. I'm taking a look into it, currently getting this error: `cannot find -lfoss: No such file or directory`. libfoss is apparently a Rust library on the `nordvpn-linux` repo 🤔 . I'm not really a Go user, so it will take some guesswork to do. Maybe next weeked suffices.
