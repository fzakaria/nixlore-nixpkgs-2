From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fileSystems: strip trailing slash of mountPoints
Date: Wed, 16 Dec 2020 08:16:16 +0000
Message-ID: <95308.c745891182@nixpkgs.nixlore.dev>
In-Reply-To: <95308@nixpkgs.nixlore.dev>
References: <95308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95308#issuecomment-745891182
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is indeed and it's a cleaner solution to the problem.

I could not figure out how to make it work with submodule names though, so duplicates are still possible. The purpose of this PR isn't to sanitise bad user configs but rather work around a bug in our handling of essential mountPoints, so that's fine.
