From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Mon, 31 Jul 2023 16:36:09 +0000
Message-ID: <243777.c1658742632@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1658742632
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we're patching it out anyway, why not just downgrade the requested version [here](https://github.com/yuzu-emu/yuzu/blob/master/CMakeLists.txt#L317)?

I thought about doing it before going this route and ended up with this to avoid having to add regexes / change this by hand every time they change it upstream.
