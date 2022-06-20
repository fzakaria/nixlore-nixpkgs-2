From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spidermonkey_91 can't be built on i686
Date: Mon, 20 Jun 2022 09:28:16 +0000
Message-ID: <177923.c1160202913@nixpkgs.nixlore.dev>
In-Reply-To: <177923@nixpkgs.nixlore.dev>
References: <177923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177923#issuecomment-1160202913
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check the full log of that build and look for `Error 1` (`make` catching the actual error) and any preceding lines with `error:` (actual error from the compiler). What you posted are just harmless warnings and `Error 2` (an error has occurred somewhere else so `make` needs to quit).
