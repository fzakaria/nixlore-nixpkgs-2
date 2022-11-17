From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 17 Nov 2022 13:53:41 +0000
Message-ID: <175649.c1318672399@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1318672399
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's important for this PR not to fall victim to scope creep or vaporware status.
Unless we there's any sign that non-structuredAttrs derivations regress, I suggest we merge this soon.

I'm 100% sure we're going to need more improvements to make structuredAttrs work for everything, but we need more eyes, PRs and cached builds to make that happen.
