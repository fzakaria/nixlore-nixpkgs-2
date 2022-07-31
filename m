From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remodel: init at 0.10.0
Date: Sun, 31 Jul 2022 18:59:56 +0000
Message-ID: <181756.c1200480382@nixpkgs.nixlore.dev>
In-Reply-To: <181756@nixpkgs.nixlore.dev>
References: <181756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181756#issuecomment-1200480382
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 `meta.platforms` is the wrong place for this IMO. The package *should* support Darwin because upstream has macOS release artifacts, but the build is *broken* on our end. `meta.broken` is the correct place for such a marking.

![Bildschirmfoto von 2022-07-31 20-59-10](https://user-images.githubusercontent.com/23431373/182041212-85170294-a989-4bd7-a33e-ff81dbfef8eb.png)
