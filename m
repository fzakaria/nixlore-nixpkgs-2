From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoise-tts: init at 2.3.0
Date: Sat, 06 Aug 2022 06:45:24 +0000
Message-ID: <176924.c1207161185@nixpkgs.nixlore.dev>
In-Reply-To: <176924@nixpkgs.nixlore.dev>
References: <176924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176924#issuecomment-1207161185
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume this package bundles the weights of a pretrained model. Those are often a couple of megabytes. What is our policy on including that in nixpkgs?

Last time I tested, this tool downloaded the compiled models on the first run
