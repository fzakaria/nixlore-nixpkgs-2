From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 23:08:23 +0000
Message-ID: <137555.c917727845@nixpkgs.nixlore.dev>
In-Reply-To: <137555@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#issuecomment-917727845
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @SuperSandro2000, I addressed your comments, but I couldn't get the tests passing in these packages unfortunately. I changed the `doCheck` comments explaining what went wrong in each package, and I at least got the tests to the point where they could run by providing the correct `checkInputs`. The tests for these packages are quite impure, and require a terminal and a working R setup in the test environment. I suspect it would be quite a bit of work to get them running.
