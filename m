From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: fix build on bash-5
Date: Sun, 26 Sep 2021 01:05:50 +0000
Message-ID: <139392.c927206654@nixpkgs.nixlore.dev>
In-Reply-To: <139392@nixpkgs.nixlore.dev>
References: <139392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139392#issuecomment-927206654
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody looks at that PR again, I just want to say for the record that the failure appearing now is weird.
The whole point of that `consumeEntire` function was to fail on binaries. So we can potentially consider the change to that function as a "bug" fix, restoring it to the intended behavior.
