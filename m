From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Minimal: disable optimizations
Date: Sat, 06 Jun 2020 05:37:08 +0000
Message-ID: <89489.c639987880@nixpkgs.nixlore.dev>
In-Reply-To: <89489@nixpkgs.nixlore.dev>
References: <89489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89489#issuecomment-639987880
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also didn't understand what went on here. @FRidh you wrote:

> `fetchpatch` is causing trouble

But in this PR you removed the patches themselves - you didn't change the _way_ they were fetched.
