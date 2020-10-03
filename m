From: "Minoru" <Minoru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Sat, 03 Oct 2020 15:07:21 +0000
Message-ID: <98471.c703117788@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-703117788
X-GitHub-Login: Minoru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! The changes look good to me. I have [a similar configuration](https://github.com/newsboat/newsboat/blob/master/.cirrus.yml#L117-L125) in Newsboat's CI, so I'm pretty confident this would work. (My CI also sets `LDFLAGS` and `CXXFLAGS`, I'm not sure if this would be needed for NixOS since you built previous Newsboat releases without these flags just fine.)
