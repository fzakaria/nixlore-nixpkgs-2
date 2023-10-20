From: "slavalamp" <slavalamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mongodb-4_4
Date: Fri, 20 Oct 2023 14:37:04 +0000
Message-ID: <258489.c1772861871@nixpkgs.nixlore.dev>
In-Reply-To: <258489@nixpkgs.nixlore.dev>
References: <258489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258489#issuecomment-1772861871
X-GitHub-Login: slavalamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue with mongodb 6, apparently it actually needs about 32gb of memory. My laptop only has 13.5 so I added a 20gb swap file and managed to build it... I saw memory usage reach 28gb once but the whole thing took an hour and a half so it might've been even higher at some point
