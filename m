From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Universal module for matrix appservices/bridges
Date: Mon, 13 Dec 2021 01:34:01 +0000
Message-ID: <114419.c992031819@nixpkgs.nixlore.dev>
In-Reply-To: <114419@nixpkgs.nixlore.dev>
References: <114419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114419#issuecomment-992031819
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just committed a test for the module, its mostly just a copy of the dendrite test.
Its not very useful right now, I'm able to invite the discord puppet bot into a room, but I don't know how to check if it joined it. And optimally the test should also send a message and check for a response, but I don't know how to check for the response yet either.
