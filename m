From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool,libtool_1_5: don't fix libtool
Date: Tue, 05 Jul 2022 23:45:30 +0000
Message-ID: <180018.c1175607125@nixpkgs.nixlore.dev>
In-Reply-To: <180018@nixpkgs.nixlore.dev>
References: <180018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180018#issuecomment-1175607125
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, the description and changes make sense. Indeed it seems like a good idea to not 'fix' the scripts at the wrong point in time 😄.

(I should try out 'cross-compiling' from x86_64 to x86_64 sometime, I remember it was failing before and rereading the commit that caused this fixup reminds me that it should be fixed)
