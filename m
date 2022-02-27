From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Sun, 27 Feb 2022 15:06:34 +0000
Message-ID: <104457.c1053582836@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1053582836
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Last known failing test (`t/lei-sigpipe.t`) was [fixed upstream](https://public-inbox.org/meta/20220227111714.GA13350@dcvr/T/#m38685d23bd686442d91a4890bac3c018d427b96b), I've disabled it until there is a new official release available.
- [X] Added `nixosTests.public-inbox` to the `passthru.tests` of the package.

AFAICS, this PR should be mergeable now.
