From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-task: 2.8.1 -> 3.0.0
Date: Wed, 10 Mar 2021 11:02:21 +0000
Message-ID: <98959.c795252172@nixpkgs.nixlore.dev>
In-Reply-To: <98959@nixpkgs.nixlore.dev>
References: <98959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98959#issuecomment-795252172
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: How did you get the valid vendorSha256?

Probably inserted there an incorrect hash of zeros, ran a `nix-build` and got the correct hash from the build error.
