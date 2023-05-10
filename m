From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-psn-gui: fix build, cleanup
Date: Wed, 10 May 2023 09:03:12 +0000
Message-ID: <230854.c1541625227@nixpkgs.nixlore.dev>
In-Reply-To: <230854@nixpkgs.nixlore.dev>
References: <230854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230854#issuecomment-1541625227
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can these use `lib.optionals` to have baseline requirements and gui additions?

Absolutely - makes complete sense. The primary goal of this PR was to unbreak the build, but I don't see a reason not to expand it to also do some cleanup.
