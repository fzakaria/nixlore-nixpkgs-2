From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of remarkable1 cross-compile
Date: Wed, 11 Nov 2020 14:23:49 +0000
Message-ID: <102503.c725451452@nixpkgs.nixlore.dev>
In-Reply-To: <102503@nixpkgs.nixlore.dev>
References: <102503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102503#issuecomment-725451452
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben OK so first a few things:

1. If the PR isn't ready pleas mark it WIP, so I know what I'm reviewing.

2. "produces dynamic executables that don't run on the tablet." Thank you for taking the time to do the build, but note that this isn't enough information for anyone to actually debug the issue.

I would like to get to the bottom of this, as having from-source builds is much more maintainable. Perhaps you can paste some errors you get? Or, if there error is very vague, try comparing the `readelf` output of the final binary or something?
