From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Thu, 09 Mar 2023 23:29:45 +0000
Message-ID: <220160.c1462978543@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1462978543
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Often downstream build systems don't handle absolute paths in BINDIR and such.

I did bisect and it also points to c09e03c1a69306c58d2f97453fe9f071171ec48a.
