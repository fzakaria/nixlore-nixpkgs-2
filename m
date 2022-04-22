From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fixes
Date: Fri, 22 Apr 2022 19:08:48 +0000
Message-ID: <169681.c1106784647@nixpkgs.nixlore.dev>
In-Reply-To: <169681@nixpkgs.nixlore.dev>
References: <169681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169681#issuecomment-1106784647
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running nixpkgs-review has gotten stuck building openmoji. (Is there a build timeout feature?) But it appears there's 118 failures. We should sort through to figure out which if any of these are new and which are existing.

Here's an abridged error log: https://gist.github.com/samuela/f4dad8455762fe70ef44044140081814

In order to make this more manageable to run nixpkgs-review, I think it'd be simpler if we did separate, smaller PRs for each commit. Is there a reason these changes need to be in a single PR?
