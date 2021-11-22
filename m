From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.21.0
Date: Mon, 22 Nov 2021 12:40:10 +0000
Message-ID: <141212.r812445189@nixpkgs.nixlore.dev>
In-Reply-To: <141212@nixpkgs.nixlore.dev>
References: <141212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141212#pullrequestreview-812445189
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! TinyGo maintainer here. I know very little about NixOS but can maybe give a few packaging suggestions.

The best way to test whether TinyGo works is by running `make smoketest`. I recommend doing that, ideally automated but it could also be done manually. That will reveal the things @deadprogram mentioned. You'll probably want to run with `XTENSA=0` (`make smoketest XTENSA=0`) to disable testing for Xtensa support as this NixOS build doesn't seem to support that.

If you have any question feel free to ask! Or if there are small patches that would make packaging easier, they could probably be included upstream as well.
