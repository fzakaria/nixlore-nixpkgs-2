From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.2.13801
Date: Thu, 09 Mar 2023 22:21:36 +0000
Message-ID: <206288.c1462908604@nixpkgs.nixlore.dev>
In-Reply-To: <206288@nixpkgs.nixlore.dev>
References: <206288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206288#issuecomment-1462908604
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about adding `doCheck=false;` ?

@drupol asked about this on Matrix, and this is what I said:

> If tests are failing, there's no easy way to fix them, and there is a comment added to that effect, I think that it's fine -- obviously, it would be better if the tests worked / we skipped the problematic tests if there are only a few of them, though.

So, essentially, I think it's fine to disable tests as long as there's a comment accompanying that.
