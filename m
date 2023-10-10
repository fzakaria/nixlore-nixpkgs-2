From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] minimal-bootstrap: component packages for `bootstrap-tools`
Date: Tue, 10 Oct 2023 12:59:59 +0000
Message-ID: <260193.c1755382278@nixpkgs.nixlore.dev>
In-Reply-To: <260193@nixpkgs.nixlore.dev>
References: <260193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260193#issuecomment-1755382278
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very cool. Some of this looks a decent amount simpler e.g. binutils vs binutils-static.

Thoughts are do we need to keep the non-static version? or are these sufficiently divergent that we can't do an `enableStatic ? true` type thing? (supporting both static and non-static is more work but that's also what we have ATM with the packages here that have both copies)
