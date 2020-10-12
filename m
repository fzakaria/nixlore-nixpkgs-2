From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openorienteering-mapper: 0.9.3 -> 0.9.4
Date: Mon, 12 Oct 2020 13:27:11 +0000
Message-ID: <100258.c707119608@nixpkgs.nixlore.dev>
In-Reply-To: <100258@nixpkgs.nixlore.dev>
References: <100258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100258#issuecomment-707119608
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * [x]  Commits LGTM, though I don't see where the darwin fix comes in.

It was broken on darwin with libsForQt514, changing to libsForQt5 solves the problem.
