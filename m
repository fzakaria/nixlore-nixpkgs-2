From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Tue, 10 Jan 2023 06:04:04 +0000
Message-ID: <200864.c1376774834@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1376774834
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's building because it can fetch it from substituters (the cache), I'm doubtful it could build it though which is weird... And I will close this issue... again... yet I expect you to have this same problem if you build your system from master in about a month when the next set of updates drops...

Here's an idea, track nixos-unstable instead of master? :wink: One isn't supposed to run systems on master.
