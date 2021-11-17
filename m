From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: revert bad update
Date: Wed, 17 Nov 2021 17:10:07 +0000
Message-ID: <146342.c971782795@nixpkgs.nixlore.dev>
In-Reply-To: <146342@nixpkgs.nixlore.dev>
References: <146342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146342#issuecomment-971782795
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There could've been a race condition at play here, maybe? Where between fetching the latest rev and computing the sha a new commit was made upstream.

If you change the rev to one before/after the stated one, does the hash match again?
