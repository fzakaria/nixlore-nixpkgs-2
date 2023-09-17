From: "carlthome" <carlthome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] puredata: upgrade to 0.54-0 and enable darwin
Date: Sun, 17 Sep 2023 15:28:23 +0000
Message-ID: <230569.c1722501565@nixpkgs.nixlore.dev>
In-Reply-To: <230569@nixpkgs.nixlore.dev>
References: <230569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230569#issuecomment-1722501565
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure what causes that, I haven't had time to investigate.

Hmm, on a skim it looks like there's a newer version of C++ assumed, since `libstdc++.so.6: cannot open shared object file: No such file or directory`
