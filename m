From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: native environment
Date: Mon, 11 Jan 2021 02:56:48 +0000
Message-ID: <108947.r564983811@nixpkgs.nixlore.dev>
In-Reply-To: <108947@nixpkgs.nixlore.dev>
References: <108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108947#pullrequestreview-564983811
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While this is intriguing, I'd argue against switching to babelfish as the default. According to the project's own README, there is still [some amount of work left to do](https://github.com/bouk/babelfish#to-do). If anybody depends on any of those not-yet-implemented features (e.g. one of the "bunch of arithmetic expressions"), their system might no longer work as expected.
