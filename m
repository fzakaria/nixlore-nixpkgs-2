From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Fri, 28 Jan 2022 09:43:05 +0000
Message-ID: <155108.c1024046749@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1024046749
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that failing of "trilinos, trilinos.passthru.tests, xyce, xyce.passthru.tests on x86_64-linux" was due to an unrelated commit in master that in the mean time has been fixed. I've re-tested my patch on master commit f9a214044be750fb8e186b21e4dbe90ad2e2c0b2 and on my machine (NixOS 21.11 linux-x86_64 )it built successfully.
