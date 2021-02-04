From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 16:49:13 +0000
Message-ID: <111932.c773450840@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#issuecomment-773450840
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Oh wow thank you, that's a much better solution. I misunderstood the original problem, it just looks like the file was being extracted with write permissions for non-owners and that's only an issue on the `$out` directory.
