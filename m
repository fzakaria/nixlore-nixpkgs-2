From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Thu, 27 Aug 2020 18:48:45 +0000
Message-ID: <95888.r476984597@nixpkgs.nixlore.dev>
In-Reply-To: <95888@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#pullrequestreview-476984597
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for all the work you have put in! I think the derivation has become much more robust as a result.Two final requested changes:

* Add `sudo` to the wrapper.
* Remove the test from this PR, with a suggestion of you the test could be structured to automatically run by Hydra/ofborg.

Then it should be ready for merging.
