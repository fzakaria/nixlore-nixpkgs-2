From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] steamPackages.steam: 1.0.0.61 -> 1.0.0.68
Date: Mon, 21 Dec 2020 01:29:18 +0000
Message-ID: <107295.c748709397@nixpkgs.nixlore.dev>
In-Reply-To: <107295@nixpkgs.nixlore.dev>
References: <107295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107295#issuecomment-748709397
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After deleting it steam starts okay.

I forgot that I also did this :)

added write permissions, so that steam is free to remove it on each invocation. It would previously just emit a warning, but now crashes.
