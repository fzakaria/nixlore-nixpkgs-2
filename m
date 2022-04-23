From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/generators: uninline recursion depth tracking
Date: Sat, 23 Apr 2022 10:59:43 +0000
Message-ID: <168327.c1107452491@nixpkgs.nixlore.dev>
In-Reply-To: <168327@nixpkgs.nixlore.dev>
References: <168327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168327#issuecomment-1107452491
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. Split `strings.repeat` into its own commit (along with the tests), restored the old `withRecursion` function and added new `withRecursionLimit` (name subject to bikeshedding); this keeps everything API compatible, except the output of `toPretty`, which I sincerely hope no one actually relies on.
