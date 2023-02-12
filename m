From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Sun, 12 Feb 2023 12:41:27 +0000
Message-ID: <213896.r1294706020@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#pullrequestreview-1294706020
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build `agda.passthru.tests.allPackages` after rebasing on `haskell-updates`, so LGTM aside from the agda-categories comment.

As another aside it would be nice if `agda.tests` and `agda.passthru.tests` were the same thing... EDIT: https://github.com/NixOS/nixpkgs/pull/215990

Reviewed-by: ncfavier <ncfavier@users.noreply.github.com>
