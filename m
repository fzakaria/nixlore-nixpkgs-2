From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Fri, 08 Sep 2023 03:29:16 +0000
Message-ID: <253939.c1711024859@nixpkgs.nixlore.dev>
In-Reply-To: <253939@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#issuecomment-1711024859
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you make the first commit switch all those conditionals to `isMinGW` so we don't need to enumerate both libcs, and then the second commit actually add ucrt?
