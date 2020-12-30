From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc10: use gcc 9 patch of mcfgthread.patch to fix MinGW build
Date: Wed, 30 Dec 2020 04:29:23 +0000
Message-ID: <107918.c752323610@nixpkgs.nixlore.dev>
In-Reply-To: <107918@nixpkgs.nixlore.dev>
References: <107918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107918#issuecomment-752323610
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I'm decently ambivalent, if we remove that file they will certainly drift out of sync. Also, I think we can go back to using `-${majorVersion}` now that we found it? 

Certainly switching repos and getting new patches is good, though.
