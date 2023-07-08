From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: init 1.27.1+k3s1; add 'builder' abstraction to allow 1.26 + 1.27 to share code
Date: Sat, 08 Jul 2023 12:24:42 +0000
Message-ID: <232963.c1627211287@nixpkgs.nixlore.dev>
In-Reply-To: <232963@nixpkgs.nixlore.dev>
References: <232963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232963#issuecomment-1627211287
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven't been given a commit bit to merge PRs myself yet, so k3s security is at the mercy of other maintainers taking time to merge relevant update PRs.

Commit bits won't make this faster to merge.

Security updates have to go through the triaging channels: https://matrix.to/#/#security:nixos.org so committers can examine them, react, etc.

Also, what makes it extra harder in the situation of k3s is the testing story for this piece of software is highly unknown for me, is approval from package maintainers enough to proceed? Is there any integration testing, etc. ?

You can ping me for merge in those situations, but in nixpkgs, commit is endorsing or taking responsibility, so it's complicated for committers to go ahead and merge anything they do not have domain expertise with.

Anyway, I think the situation proves a bit my point on `knownVulnerabilities` :) — it's also very hard to make users of k3s responsible for a piece of software if they will not even get pinged whenever there is a need for help upstream to sort out the security issues.

I will go ahead and merge #239030.
