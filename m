From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vhd2vl: Fix executable name
Date: Fri, 15 Jul 2022 11:21:40 +0000
Message-ID: <177493.c1185448108@nixpkgs.nixlore.dev>
In-Reply-To: <177493@nixpkgs.nixlore.dev>
References: <177493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177493#issuecomment-1185448108
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I thought I had tried building it - maybe was on an old nixpkgs. I've added a "fix", by undoing a previous fix by @amjoseph-nixpkgs, but reading #172443 it sounds like the tests (and even the executable?) are plain flaky/non-deterministic. If that's the case it would make more sense to disable the tests.
