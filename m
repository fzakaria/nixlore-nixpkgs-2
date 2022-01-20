From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 10:33:56 +0000
Message-ID: <155839.c1017335320@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017335320
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's kind of the wrong way around, `imports`-ing stuff you don't need and then disabling it, but it's the best we can do without RFC22  / Minimal module list.

I've opened https://github.com/NixOS/nixpkgs/pull/148456 and #153211 to work towards those goals with minimal impact on regular NixOS.
