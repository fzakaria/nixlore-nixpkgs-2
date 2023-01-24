From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash: add debug info
Date: Tue, 24 Jan 2023 10:08:40 +0000
Message-ID: <212256.c1401671722@nixpkgs.nixlore.dev>
In-Reply-To: <212256@nixpkgs.nixlore.dev>
References: <212256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212256#issuecomment-1401671722
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason why `separateDebugInfo=true` isn't the default? (it has no effect on platforms which don't support it -- i.e. non-Linux-GCC).

I can't find the discussion now (it was somewhere here on GitHub), but as I recall it's purely because people were worried about a big bang increase in the size of the binary cache, especially since the thinking was that for the packages with the biggest debug info (big graphical applications, for example), the debug info might never be used.  So for that reason, I've only added debug info so far to packages where I've found myself needing to run a debugger on them, and tested that it works.
