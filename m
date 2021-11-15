From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build interactive test driver anymore
Date: Mon, 15 Nov 2021 19:09:05 +0000
Message-ID: <146169.c969228338@nixpkgs.nixlore.dev>
In-Reply-To: <146169@nixpkgs.nixlore.dev>
References: <146169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146169#issuecomment-969228338
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly reviews and minor additions though.

Maybe #126713 broke it, but that's just a guess. Probably best to bisect with `bisect start -- <paths>` if going back to before that doesn't fix the problem.
