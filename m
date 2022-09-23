From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Fri, 23 Sep 2022 20:03:33 +0000
Message-ID: <192086.c1256623503@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1256623503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we have any alternatives to that? Could we replace the executable in place and move the unwrapped one somewhere else in the store? Or can we modify the binary wrapper to act more disguised so that applications behave and work like they would normally do? Maybe we should add a special environment variable to the wrappers to skip all wrapping if not desired and just exec immediately ?
