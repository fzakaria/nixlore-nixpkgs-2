From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.h3: 3.7.0 -> 3.7.1
Date: Fri, 05 Feb 2021 17:59:52 +0000
Message-ID: <111968.c774191546@nixpkgs.nixlore.dev>
In-Reply-To: <111968@nixpkgs.nixlore.dev>
References: <111968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111968#issuecomment-774191546
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @kalbasit: I don't think I have the ability to fix it on Darwin. The error message is in Sandro's logs (e.g. https://termbin.com/slhf). If you want to pick up the PR and take it forward, that would be fine with me.

That error will be addressed by removing the CMake component from this package and use the h3 package instead as it did before. That way it will work anywhere the h3 package works.
