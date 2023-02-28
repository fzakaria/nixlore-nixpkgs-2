From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Barrier is unmaintained - alternative is available
Date: Tue, 28 Feb 2023 03:52:41 +0000
Message-ID: <194432.c1447533633@nixpkgs.nixlore.dev>
In-Reply-To: <194432@nixpkgs.nixlore.dev>
References: <194432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194432#issuecomment-1447533633
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I've debugged `barrier` to see why it wasn't writing the certificate, only to find someone had got there first https://github.com/input-leap/input-leap/commit/4874f4553025a3b9242e2bfb00f527079c023840, but it seems like I can maybe still be of use? I've made a PR against your branch, it compiles and works for me :)

https://github.com/shymega/nixpkgs/pull/1#pullrequestreview-1316744491

Hope it helps and welcome to NixOS :)
