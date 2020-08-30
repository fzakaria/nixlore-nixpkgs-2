From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Sun, 30 Aug 2020 16:42:22 +0000
Message-ID: <96633.c683442457@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-683442457
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, failure means it looks like it exits immediately. Any idea why that could be happening? Not being started via systemd...?
Here's the module https://github.com/NixOS/nixpkgs-channels/commit/ba930d8679a3945e9a2196f22bda8a1f06972438 .
I guess this could kind of be tested by manually trying to launch the service.
