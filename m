From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser-qt5: replace qt5.qutebrowser
Date: Sat, 26 Aug 2023 21:25:15 +0000
Message-ID: <251671.c1694504530@nixpkgs.nixlore.dev>
In-Reply-To: <251671@nixpkgs.nixlore.dev>
References: <251671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251671#issuecomment-1694504530
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I agree that it's annoying some people would have to replace `qutebrowser` with `qutebrowser-qt5` after this change I see a benefit in having `qutebrowser` be the default that upstream suggests, i.e. Qt6. Until https://github.com/NixOS/nixpkgs/pull/245322 is ready we sadly can't choose the correct version for people.
