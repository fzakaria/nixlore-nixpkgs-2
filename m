From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: fix SyntaxError: invalid syntax
Date: Thu, 12 May 2022 10:19:44 +0000
Message-ID: <171424.c1124818319@nixpkgs.nixlore.dev>
In-Reply-To: <171424@nixpkgs.nixlore.dev>
References: <171424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171424#issuecomment-1124818319
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this in #172682. I just removed the check instead. This way the wrapper isn't skipped in case something in it is ever needed. I'm not sure what conditions would ever happen on accident to make the program execute itself with the wrong python interpreter anyways.
