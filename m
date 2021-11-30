From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsos: init at 0.7.19
Date: Tue, 30 Nov 2021 05:10:05 +0000
Message-ID: <147771.c982291066@nixpkgs.nixlore.dev>
In-Reply-To: <147771@nixpkgs.nixlore.dev>
References: <147771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147771#issuecomment-982291066
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bash completion isn't installed because you never call the postInstall phase from installPhase. I've fixed it for you in [this patch](http://0x0.st/-hoi.txt). I also added busybox as a dependency because otherwise xsos couldn't find `runlevel`
