From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 98: lua-5.3.6: 3 advisories [8.8]
Date: Tue, 09 Feb 2021 13:20:42 +0000
Message-ID: <109190.c775930054@nixpkgs.nixlore.dev>
In-Reply-To: <109190@nixpkgs.nixlore.dev>
References: <109190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109190#issuecomment-775930054
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These vulnerabilities are present in the latest version of Lua 5.3, and only appear to be fixed on Lua 5.4.

The current default lua version is 5.2. Perhaps it would be worth investigating whether the problems also affect 5.1 and 5.2, or only 5.3?

In any case perhaps we should start encouraging people to move to Lua 5.4?
