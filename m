From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Wed, 09 Nov 2022 02:08:00 +0000
Message-ID: <186316.r1173146347@nixpkgs.nixlore.dev>
In-Reply-To: <186316@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#pullrequestreview-1173146347
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

After [discussing with some others on Matrix](https://matrix.to/#/!kjdutkOsheZdjqYmqp%3Anixos.org/%244xnK6C7WKMe0n5WstzuKCN7CqijMBlksLDPyb-YRdJQ):

1. Please squash the 3.1.0 and 3.0.0 bump -- we generally don't like having intermediate bumps.
2. I and others am of the opinion that the `fetchYarnDeps` migration should be squashed into the previous commit -- there's no reason for the intermediate dependency file modifications.
3. Maybe drop the "wrap lines" commit/squash it somewhere? Not sure, but it was mentioned by someone so I figured I'd put it here.

Thanks, and sorry this is taking so long.
