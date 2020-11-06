From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge ungoogled-chromium back into the chromium expressions?
Date: Fri, 06 Nov 2020 17:07:10 +0000
Message-ID: <102965.c723193138@nixpkgs.nixlore.dev>
In-Reply-To: <102965@nixpkgs.nixlore.dev>
References: <102965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102965#issuecomment-723193138
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been building and testing both the `chromium` and `ungoogled-chromium` recent PRs, and I expect to be able to continue doing so for the foreseeable future.  Review is much easier if the derivations use (mostly) shared nix expressions.  I'm very much in favor of this proposal, so long as the patchset for `ungoogled-chromium` doesn't fall so far behind regular `chromium` that it requires a bunch of special cases in the nix expressions for us to continue to build it.
