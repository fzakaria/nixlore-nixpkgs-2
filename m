From: "sebkur" <sebkur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briar-desktop: use tor binary shipped by upstream
Date: Tue, 25 Jul 2023 15:24:56 +0000
Message-ID: <245398.c1650054652@nixpkgs.nixlore.dev>
In-Reply-To: <245398@nixpkgs.nixlore.dev>
References: <245398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245398#issuecomment-1650054652
X-GitHub-Login: sebkur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and another pro would be that as far as I can tell the workaround with replacing the tor binary is not working (we changed the way to is packaged recently and hence the code related to unpacking the binaries from archives inside the jar is no longer valid. the binaries are now directly packaged within subdirectories of the jar file)
