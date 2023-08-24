From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libcxxabi on Darwin
Date: Thu, 24 Aug 2023 07:08:27 +0000
Message-ID: <251091.c1691126557@nixpkgs.nixlore.dev>
In-Reply-To: <251091@nixpkgs.nixlore.dev>
References: <251091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251091#issuecomment-1691126557
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up, I'm about to be offline for a week, so I won't be able to respond after a few hours. I don't have a darwin machine so may need help to determine what's wrong (though I will take a look at `--system x86_64-darwin` expressions to see if I can spot what's wrong).

1) Please can you provide a commit hash of nixpkgs that you're building?
2) Are you able to test nixpkgs a) fa7988189f23 and b) 30ebda75674a? If (b) fails, but not (a), then #246577 is implicated.
