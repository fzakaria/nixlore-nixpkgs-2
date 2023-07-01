From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: disable failing test
Date: Sat, 01 Jul 2023 10:04:16 +0000
Message-ID: <240720.c1615824589@nixpkgs.nixlore.dev>
In-Reply-To: <240720@nixpkgs.nixlore.dev>
References: <240720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240720#issuecomment-1615824589
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this and found NixOS/nixpkgs#240476 to be at fault.
