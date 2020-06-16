From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.16.0 -> 0.17.0
Date: Tue, 16 Jun 2020 13:27:08 +0000
Message-ID: <90591.c644764515@nixpkgs.nixlore.dev>
In-Reply-To: <90591@nixpkgs.nixlore.dev>
References: <90591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90591#issuecomment-644764515
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It runs out of file handles, so it's #70646 again. What does that mean? I can't find a solution in that issue, but somehow the build succeeded later. In #80209 @bhipple says about the same problem
> I'm guessing it'll build eventually?

So, just wait and rebuild?
