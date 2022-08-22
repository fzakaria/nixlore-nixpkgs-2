From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] python310Packages.nbconvert: use mistune 2.x
Date: Mon, 22 Aug 2022 10:53:59 +0000
Message-ID: <187550.c1222186365@nixpkgs.nixlore.dev>
In-Reply-To: <187550@nixpkgs.nixlore.dev>
References: <187550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187550#issuecomment-1222186365
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about the implication it has on nbconvert. The CVE is about catastrophic backtracking, a potentially endless search. This clearly could be an issue. `nbconvert` is a tool and library for converting notebooks. What's the worst case I can come up with? DDOS of an nbconvert service.

To me this is a perfect case where having the vulnerability being mentioned is good, and users simply should accept the risk.
