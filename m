From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix running rmlint --gui
Date: Wed, 17 Jun 2020 17:36:54 +0000
Message-ID: <90267.c645518655@nixpkgs.nixlore.dev>
In-Reply-To: <90267@nixpkgs.nixlore.dev>
References: <90267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90267#issuecomment-645518655
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened an issue at https://github.com/sahib/rmlint/issues/419 about moving the GUI into a separate binary.

After some thinking, I'll also flip `withGui` to false for the time being.

I could imagine people wanting to run this on headless systems, without pulling in all of GTK+.
