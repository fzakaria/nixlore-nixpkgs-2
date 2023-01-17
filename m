From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] aflplusplus: 2.64c -> 4.05c
Date: Tue, 17 Jan 2023 06:52:06 +0000
Message-ID: <211189.c1384911915@nixpkgs.nixlore.dev>
In-Reply-To: <211189@nixpkgs.nixlore.dev>
References: <211189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211189#issuecomment-1384911915
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this initial work! It does seem like it's already in a good shape, if I find some time soon I might pick it up and get it over the finish line. I find it kind of hard to maintain this since I haven't used the wine / blackbox fuzzing ever and we try to support it in this package. We should really have a more extensive test suite with the various forms that afl supports, their own suite is (was?) rather limited.

Personally I'd rather get this up to date without some optional things if that means we can at least update it. Wdyt @risicle ?
