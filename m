From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: more context when step finishes, give more functions nested labels
Date: Mon, 22 Nov 2021 17:40:14 +0000
Message-ID: <146512.c975766333@nixpkgs.nixlore.dev>
In-Reply-To: <146512@nixpkgs.nixlore.dev>
References: <146512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146512#issuecomment-975766333
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, I think it's fair to add "debugging-info" to our test suite. I might even argue that all the "must succeed:" stuff is also debugging-related... If someone comes across an issue with some test, it will make tracking it down easier. Better to have it now than to need it later.
