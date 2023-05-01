From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clonehero: 0.23.2.2 -> 1.0.0.4080
Date: Mon, 01 May 2023 19:18:37 +0000
Message-ID: <229321.c1530101608@nixpkgs.nixlore.dev>
In-Reply-To: <229321@nixpkgs.nixlore.dev>
References: <229321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229321#issuecomment-1530101608
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could potentially work, but I'm a bit cautious trying to paper over something that's designed to have an explicit migration step. I'm just not sure of all the potential ways that things could go wrong.

I think the safest best would be to copy the files over, but then you'd have duplicates between the two folders. 

Although, I also think it would be smarter not to try to be clever about it and just shift it to next release (even though that really sucks 😞)
