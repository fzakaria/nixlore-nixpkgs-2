From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: add support for Apple M1
Date: Thu, 24 Mar 2022 07:26:51 +0000
Message-ID: <160115.c1077317090@nixpkgs.nixlore.dev>
In-Reply-To: <160115@nixpkgs.nixlore.dev>
References: <160115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160115#issuecomment-1077317090
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@steinybot 

I noticed now I need to download all IDEs and calculate the hashes. But the original Perl scripts do not.
After digging in .pl script, I found a link can get the hash directly.

https://download.jetbrains.com/cpp/CLion-2021.3.4.tar.gz.sha256

So please prefetch all hashes instead of re download all IDEs...?
