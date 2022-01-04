From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtsvg fails to build on x86_64-darwin [21.11]
Date: Tue, 04 Jan 2022 01:06:10 +0000
Message-ID: <152902.c1004457891@nixpkgs.nixlore.dev>
In-Reply-To: <152902@nixpkgs.nixlore.dev>
References: <152902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152902#issuecomment-1004457891
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this to a4a044265616155eb63dbd81a450cb174808561f. No idea why that bump would be causing this error, though. (Also note that the commit it's cherry-picked from is still on staging-next and hasn't hit master yet. Hasn't built yet but might end up causing the same issue.)
