From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 28 Jan 2021 10:01:09 +0000
Message-ID: <105026.c768940178@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-768940178
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that Hydra isn't even able to [evaluate the jobset](https://hydra.nixos.org/jobset/nixpkgs/aarch64-darwin) since the last rebase. Unfortunately the error log doesn't reveal the real reason (on a quick look at least). It's been tried multiple times, so it shouldn't be a transient glitch.

I pushed a guess based on the ofborg failure log. If this doesn't fix it, how do I do a "hydra-like" evaluation to track this down?

Update: The merge conflicts prevent this method of debugging.
