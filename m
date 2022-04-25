From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Mon, 25 Apr 2022 16:37:45 +0000
Message-ID: <93327.c1108797354@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-1108797354
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The root reason for me is; the maintainers seem indifferent to disscussions around fixing foundational problems that totally undermine reliability/stability/purity.

> The issue with a particular package ? => just create an issue on the package manager (nixpkg) repo
and want to publish a tiny update to your package? => you need a PR against nixpkg directly

>were just nails in the coffin below the flashing "this is un-maintenable/un-scaleable" sign 😕

I'm excited to announce these^ statements may no longer be true as of that conversation in the comment above
[Nixpkgs current development workflow is not sustainable](https://discourse.nixos.org/t/nixpkgss-current-development-workflow-is-not-sustainable/18741/62).

### Update for this Issue

Version search is a small piece of a larger issue: general package search-ability. And I'm hopeful the discussion/proposal [here](https://github.com/NixOS/rfcs/pull/123#issuecomment-1108745424) will get some traction since it paves the way for solving this problem and the maintainability problem.

I should mention that my old statement:

> How can I possibly care about the new flakes system when there isn't even a canonical name/version for packages? 

has aged quite poorly. Now that I have much more experience and understand flakes, I can say the Nix overhaul I was talking about is (or can be) flakes. And core contributors have been working on that since before this issue was opened. Flakes are a standardization of package format, and this [proposal](https://github.com/NixOS/rfcs/pull/123#issuecomment-1108745424) is trying get searchable fields added to the format.
