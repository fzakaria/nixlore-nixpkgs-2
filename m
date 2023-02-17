From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.3 -> 1.7.4
Date: Fri, 17 Feb 2023 21:22:31 +0000
Message-ID: <216795.c1435282543@nixpkgs.nixlore.dev>
In-Reply-To: <216795@nixpkgs.nixlore.dev>
References: <216795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216795#issuecomment-1435282543
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing test is from dmlc core (a dependency) instead of xgboost, and xgboost doesn't use that part of code (thread pool). It can be safely skipped.

Let me take a look tomorrow if the test must pasa, I vaguely remember that test uses sleep to wait for thread, which can be inaccurate.
