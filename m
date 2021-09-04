From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Sat, 04 Sep 2021 13:19:50 +0000
Message-ID: <135840.c912973359@nixpkgs.nixlore.dev>
In-Reply-To: <135840@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#issuecomment-912973359
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toHexString` is worth to implement as a native C++.
Or, better, `sprintf` as native and `toHexString = builtins.sprintf "%X";`
