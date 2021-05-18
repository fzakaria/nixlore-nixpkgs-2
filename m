From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spass: fix darwin build
Date: Tue, 18 May 2021 14:14:23 +0000
Message-ID: <123509.c843208631@nixpkgs.nixlore.dev>
In-Reply-To: <123509@nixpkgs.nixlore.dev>
References: <123509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123509#issuecomment-843208631
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this. It doesn't actually build without `gccStdenv`. Looks like it'd mostly just be some makefile changes that'd need to be upstreamed, but I don't see a way to contact upstream.

cc @mbode just in case you are interested in pursuing this, but I'm leaving it as is. 🙂
