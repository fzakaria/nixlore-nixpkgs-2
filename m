From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound module: forward-zone generated incorrectly
Date: Sat, 19 Jun 2021 09:26:02 +0000
Message-ID: <127386.c864381485@nixpkgs.nixlore.dev>
In-Reply-To: <127386@nixpkgs.nixlore.dev>
References: <127386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127386#issuecomment-864381485
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I got it. `local-zone`, `local-data`, and `domain-insecure` options should be part of the `server` clause.
