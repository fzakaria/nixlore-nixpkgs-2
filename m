From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.sway: don't use ORC
Date: Wed, 21 Jun 2023 19:20:26 +0000
Message-ID: <238997.r1491466867@nixpkgs.nixlore.dev>
In-Reply-To: <238997@nixpkgs.nixlore.dev>
References: <238997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238997#pullrequestreview-1491466867
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It basically seems fine to me but would you mind briefly documenting in the commit message why we're making these changes (1-2 sentences and a link to https://github.com/NixOS/nixpkgs/issues/238642 should be enough)? Commit messages / documentation is important to me. I can also take care of it if you don't want.

And did you test if everything looks fine with a Nixpkgs revision where the OCR part fails? I'm asking because it could fail for good reasons. I'm also not keen on removing OCR tbh. It was never required but it always provided the extra security that the text rendering works properly (this already caused issues in the past - with Chromium as well). But we can certainly drop the OCR support for now as long as someone can confirm that only the OCR is the issue.
