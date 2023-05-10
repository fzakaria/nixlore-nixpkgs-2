From: "rrix" <rrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Wed, 10 May 2023 17:07:18 +0000
Message-ID: <229766.c1542540251@nixpkgs.nixlore.dev>
In-Reply-To: <229766@nixpkgs.nixlore.dev>
References: <229766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229766#issuecomment-1542540251
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rrix I build it on my machine. It works. Thank you for your work. I also tried #230938 , which copies fonts from upstream repo. I think that method is better, although it may create redundant data.

Yeah, i can see that being maybe better though; im not sure upstream intends to enable full lua 5.2 compat as in that PR though, why wouldnt they ship their vendored luajit like that rather than ship this one-off table.pack patch? ultimately if it works i dont really care which direction we go though, i just wanna read my books on the go ;)
