From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail.wrappedBinaries has no effect
Date: Fri, 31 Dec 2021 21:27:40 +0000
Message-ID: <152852.c1003453685@nixpkgs.nixlore.dev>
In-Reply-To: <152852@nixpkgs.nixlore.dev>
References: <152852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152852#issuecomment-1003453685
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the result of `cat $(which thunderbird)`? Specifically, what are the contents of the thunderbird which is on your path and where does it link to?

Also, does thunderbird start in firejail when manually invoking `firejail thunderbird`? (I think you should use the actual path to thunderbird as it might attempt to run firejail withing firejail)
