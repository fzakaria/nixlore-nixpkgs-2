From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htop: add test with expect
Date: Thu, 03 Mar 2022 09:15:43 +0000
Message-ID: <161853.c1057834815@nixpkgs.nixlore.dev>
In-Reply-To: <161853@nixpkgs.nixlore.dev>
References: <161853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161853#issuecomment-1057834815
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is awesome, but it times out on ofborg on macOS. Any idea why it would hang? Otherwise, disabling on darwin seems acceptable.

I'm not sure, this method of testing is not fundamentally linux-only (see #161707), but I don't have a macos box to test this on.
