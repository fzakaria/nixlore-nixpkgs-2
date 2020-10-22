From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetype: 2.10.2 -> 2.10.4 (CVE-2020-15999)
Date: Thu, 22 Oct 2020 09:52:16 +0000
Message-ID: <101199.c714376056@nixpkgs.nixlore.dev>
In-Reply-To: <101199@nixpkgs.nixlore.dev>
References: <101199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101199#issuecomment-714376056
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TredwellGit Damn I should have read your comment before reverting. I'm somewhat anxious of backporting #101215, as I'm afraid bumping ghostscript will break even more stuff.

Just discovered, that the [Archlinux page about CVE-2020-15999](https://security.archlinux.org/CVE-2020-15999) links a [patch](http://git.savannah.nongnu.org/cgit/freetype/freetype2.git/commit/?id=a3bab162b2ae616074c8877a04556932998aeacd).

I'll investigate into wether we could just backport this patch without breaking freetype API.
