From: "kkharji" <kkharji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlang: weekly.2021.51 -> 2022.07
Date: Wed, 23 Feb 2022 04:47:55 +0000
Message-ID: <161333.c1048446638@nixpkgs.nixlore.dev>
In-Reply-To: <161333@nixpkgs.nixlore.dev>
References: <161333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161333#issuecomment-1048446638
X-GitHub-Login: kkharji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vlang tools get compiled on the first usage, but it can't write it source directory. As a solution, I'm going to pre-build it in installation phase.
