From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lvm2-activation-generator: fix warnings on activation
Date: Mon, 16 Nov 2020 17:30:44 +0000
Message-ID: <103876.c728211348@nixpkgs.nixlore.dev>
In-Reply-To: <103876@nixpkgs.nixlore.dev>
References: <103876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103876#issuecomment-728211348
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting tooling they got over there…
As you can see from the other things putting things in `lvm.conf`, they don't even use `config {}`, which also works.

Well, but then this is probably good to go.
