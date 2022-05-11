From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: breaks downstream derivations which edit wrappers
Date: Wed, 11 May 2022 19:40:46 +0000
Message-ID: <172592.c1124217774@nixpkgs.nixlore.dev>
In-Reply-To: <172592@nixpkgs.nixlore.dev>
References: <172592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172592#issuecomment-1124217774
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the same fix for the firefox thing applies here.

Adding a generic way of extracting the original arguments to makeWrapper somewhere in `pkgs/build-support` sound like a good way of dealing with this for the general case? I could extract out the code you added in #171985.

The issue isn't specific to discord, it's just the first thing I ran into.
