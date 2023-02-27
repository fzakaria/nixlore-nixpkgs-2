From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update-python-libraries: Add support for fetchgit, package can deny bulk updates, and more robust hash matching
Date: Mon, 27 Feb 2023 14:11:34 +0000
Message-ID: <216135.c1446391197@nixpkgs.nixlore.dev>
In-Reply-To: <216135@nixpkgs.nixlore.dev>
References: <216135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216135#issuecomment-1446391197
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues that I found:
- On `ibis-framework` it would update the wrong fetcher. 52d2e3c4ada4a05239db64069710be59cf3ae912
- On `limits` we ignore `postFetch`. 4aa8e8a4038b93c0cc7cf5ec509971a4cff708ed
