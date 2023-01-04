From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: Move tests into passthru.tests
Date: Wed, 04 Jan 2023 00:34:55 +0000
Message-ID: <208771.c1370364321@nixpkgs.nixlore.dev>
In-Reply-To: <208771@nixpkgs.nixlore.dev>
References: <208771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208771#issuecomment-1370364321
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, sorry. I don't think it's a good idea to do this for the given reason.

Moving tests into passthru should only be done in the case where it would cause an infinite recursion problem.
