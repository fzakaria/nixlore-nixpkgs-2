From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 104: djvulibre-3.5.28: 5 advisories [7.8]
Date: Tue, 01 Aug 2023 06:57:12 +0000
Message-ID: <132114.c1659686216@nixpkgs.nixlore.dev>
In-Reply-To: <132114@nixpkgs.nixlore.dev>
References: <132114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132114#issuecomment-1659686216
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize this is an old issue, but since this isn't closed I'll leave an update here.

This issue is apparently fixed with Fedora patches: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=988215#12 that have been merged upstream: https://sourceforge.net/p/djvu/djvulibre-git/ci/cd8b5c97b27a5c1dc83046498b6ca49ad20aa9b6. 

However, there has not been an upstream release that would include those fixes. Other distributions (e.g. Debian, Fedora) apparently use a patched version of djvulibre. 

Should we include those fix patches in nixpkgs too?
