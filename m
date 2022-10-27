From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Thu, 27 Oct 2022 13:40:56 +0000
Message-ID: <170466.c1293544082@nixpkgs.nixlore.dev>
In-Reply-To: <170466@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#issuecomment-1293544082
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's failing in a similar way for me on sway. 22.09 is out (this PR is for 22.04). i tried updating `version = "22.09";` and `hash = "sha256-wHE8HPnjXd+5UG5WEMd7+m1hu2G3XHq/eVQNznvS/zc=";` -- no dice.

for me it takes a good 2 minutes of hanging after "Loading any accounts from settings" until it segfaults. i don't know if that's just how long it takes to coredump, or if maybe it just needs some accounts file for it to work?
