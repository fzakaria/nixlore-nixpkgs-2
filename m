From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add new assert function: assertSubListOf
Date: Fri, 07 Jan 2022 13:14:57 +0000
Message-ID: <153740.c1007398067@nixpkgs.nixlore.dev>
In-Reply-To: <153740@nixpkgs.nixlore.dev>
References: <153740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153740#issuecomment-1007398067
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's much better.
Even better if you could prefix the package name to the `name` argument in your invocations. That way users will often have enough context so they don't even have to use `--show-trace`.
