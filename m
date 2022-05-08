From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-xml-utils: 8.3 -> 8.4
Date: Sun, 08 May 2022 06:12:38 +0000
Message-ID: <167219.c1120357897@nixpkgs.nixlore.dev>
In-Reply-To: <167219@nixpkgs.nixlore.dev>
References: <167219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167219#issuecomment-1120357897
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks okay.

	* hxselect.c: The :attr() pseudo-element was only matched if it
	was on the first selector, not if it was on a subsequent selector
	in a comma-separated list of selectors. (Found and fixed by Bas
	Ploeger.)

	* tests/select33.sh: Added test for multiple :attr()
	selectors. (Contributed by Bas Ploeger.)
