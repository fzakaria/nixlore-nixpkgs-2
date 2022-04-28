From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 16:53:48 +0000
Message-ID: <170346.c1112440090@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1112440090
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also do it entirely in Python.

You mean the package/unpackage? Do you have an example?

The file format from `METADATA` seems simple enough that I think I will write a parser. But if there is some parser available, it would probably be a good idea to use it (specially if it is from the official wheel package).

> 99.9% of the cases.

Sure this looks like a good idea them. Will convert this PR to draft again and make a PoC once I have free time.
