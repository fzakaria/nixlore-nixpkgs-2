From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When reconnecting Thunderbolt dock, I get a kernel stacktrace in the logs
Date: Fri, 18 Nov 2022 14:31:05 +0000
Message-ID: <201661.c1320072327@nixpkgs.nixlore.dev>
In-Reply-To: <201661@nixpkgs.nixlore.dev>
References: <201661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201661#issuecomment-1320072327
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whooops, sorry for pinging the wrong folks 😅 Should I ping the actual maintainers?

Looking into the arch thread it seems 5.16 could fix it but it's not available in nixpkgs? 🤔
6.0 is not compatible with the proprietary nvidia module (I get a compilation error), I'm now trying to revert to 5.10 and see what happens

EDIT: 5.10 is apparently worse, my USB hub is not recognized even when directly attached
