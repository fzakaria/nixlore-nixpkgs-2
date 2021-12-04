From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdns-admin: fix and add module
Date: Sat, 04 Dec 2021 17:21:45 +0000
Message-ID: <147714.c986061826@nixpkgs.nixlore.dev>
In-Reply-To: <147714@nixpkgs.nixlore.dev>
References: <147714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147714#issuecomment-986061826
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice find!
I cherry-picked your commit and added a `secretKeyFile` and `saltFile` option as you suggested.
