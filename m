From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add missing removeAttrs builtin
Date: Thu, 20 Apr 2023 11:09:03 +0000
Message-ID: <227124.c1516140816@nixpkgs.nixlore.dev>
In-Reply-To: <227124@nixpkgs.nixlore.dev>
References: <227124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227124#issuecomment-1516140816
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not curry friendly, I agree.
Even better is to design your expressions so that you don't need `removeAttrs`. It's usually for separating things that should have been separated from the start. Wishful thinking though.

How about a new name for the flipped version?
`deleteAttrs`, `removeAttrsByNames`, `elideAttrs`, `omitAttrs`, `excludeAttrs`. Plenty of choice.
