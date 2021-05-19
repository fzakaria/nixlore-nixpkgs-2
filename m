From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.trivial is always a changed path
Date: Wed, 19 May 2021 20:45:37 +0000
Message-ID: <123572.c844459394@nixpkgs.nixlore.dev>
In-Reply-To: <123572@nixpkgs.nixlore.dev>
References: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572#issuecomment-844459394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ofborg doesn't rebase PRs so if the PR is based on a master that's of the wrong age, you'll still see this happen. Please check that the PR includes the improved test.
