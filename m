From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add VLS (new Vue language server) as a new node package
Date: Sat, 24 Apr 2021 09:47:32 +0000
Message-ID: <120498.r644017694@nixpkgs.nixlore.dev>
In-Reply-To: <120498@nixpkgs.nixlore.dev>
References: <120498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120498#pullrequestreview-644017694
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The change itself looks good and basic completion using VLS seems to work. There are a few remaining things left:

* Fix the commit message to conform with [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) and check off "Fits CONTRIBUTING.md"
* Remove the merge commit and rebase if necessary (See [making patches](https://github.com/NixOS/nixpkgs/blob/master/doc/contributing/submitting-changes.chapter.md#making-patches-submitting-changes-making-patches))
* Run `bin/vls` and check off  "Tested execution of all binary files". This is a good opportunity to catch packaging issues, and it'd be best if people actually using the package can test it.
