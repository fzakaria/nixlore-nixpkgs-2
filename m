From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: markdown option docs
Date: Fri, 10 Jun 2022 23:39:37 +0000
Message-ID: <176146.c1152802644@nixpkgs.nixlore.dev>
In-Reply-To: <176146@nixpkgs.nixlore.dev>
References: <176146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176146#issuecomment-1152802644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 - [x] converted entries render as usual
 - [x] non-converted entries render as usual
 - [x] implementation looks good

> does this need more modules converted as examples?

I don't think it helps with review and merge. If you're not confident that others can contribute conversion PRs, you could do some more, but leave them for a follow-up PR.

Some documentation will be helpful:
  - [x] Nixpkgs [Contributing to this documentation/Syntax](https://nixos.org/manual/nixpkgs/unstable/#sec-contributing-markup)
      - this already explains the existing markdown syntax used in manuals. Is it complete for the purpose of options? Any differences?
  - [x] NixOS [Writing Documentation](https://nixos.org/manual/nixos/unstable/index.html#sec-writing-documentation)
      - reference the Nixpkgs manual?
  - [ ] N/A? Temporary-ish process documentation will suffice, e.g. github issue. NixOS [Contributing to this manual](https://nixos.org/manual/nixos/unstable/index.html#chap-contributing)
      - would be nice to have some links to the other sections

When those are done and it's ready for other to start contributing, I think we're ready for a merge.
