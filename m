From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_13: fix julia_13 missing Lib of lapack.
Date: Mon, 01 Jun 2020 19:43:57 +0000
Message-ID: <89270.c637064569@nixpkgs.nixlore.dev>
In-Reply-To: <89270@nixpkgs.nixlore.dev>
References: <89270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89270#issuecomment-637064569
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests still fail on OfBorg. I'm a little leery of disabling tests in a PR that doesn't include that in the title.

yeh, we had a discussing in julia_13 PR. https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-593556863 about disable the test file. In expected testing that is 
> You either have to do some text substitution on the test file (e.g., use sed to put a # in front of the line that runs the test) or remove or zero the test file itself. I'll submit my suggested cleanups when I get the chance (currently just having problems with one more test that I'm tracking down).

but, Until this time the testing problem still in here. that is why the Julia didn't have binary cache in hydra CI.

> Tests still fail on OfBorg.
