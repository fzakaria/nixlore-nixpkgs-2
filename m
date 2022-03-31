From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dnspython: disable flaky tests on darwin
Date: Thu, 31 Mar 2022 01:40:28 +0000
Message-ID: <166297.c1083962259@nixpkgs.nixlore.dev>
In-Reply-To: <166297@nixpkgs.nixlore.dev>
References: <166297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166297#issuecomment-1083962259
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had some python tests be flaky on local on aarch64-darwin.
I was surprised to see that just restarting the build fixed it.
I didn't take the actual reference of the test, but will do next time I run into those.
