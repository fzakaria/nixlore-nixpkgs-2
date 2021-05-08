From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 13:15:07 +0000
Message-ID: <121713.c835359207@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835359207
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course we could consider doing this differently. We could e.g. only mark a build broken if it is broken on all platforms and remove supported platforms if it is only broken on some. Then we could proceed and propagate the dont-distribute state based on the platform. A lot of that is probably automatable but I am hesitant to put it on my todo-list.

Automating platform-specifics is a huge headache in my estimation and probably not worth it as most packages we have are portable (as evidenced by the surprisingly low failures we got by adding more platforms to the jobset). Thus I'm quite confident that we'll be able to address this by making manual intervention more convenient.
