From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 24 Jan 2021 04:27:09 +0000
Message-ID: <100155.c766289383@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-766289383
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's early enough in the release cycle that this will have a good amount of time for testing still. My gut feeling is we should be careful to not use this new option in modules where the value can't be overridden... but I don't have anything hard to back that up.

I propose merge very soon to maximize testing time, if no one has any problems.
