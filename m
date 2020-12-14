From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Mon, 14 Dec 2020 10:12:34 +0000
Message-ID: <106000.c744334535@nixpkgs.nixlore.dev>
In-Reply-To: <106000@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#issuecomment-744334535
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If add-ons are removed and reinstalled, the settings are cleared. Is this an expected behavior?
> 
> Thanks for testing it! I can't change that behavior because this is up to the Firefox developers to decide how to handle the case when an extension gets removed through not being on the whitelist anymore. Upgrading addons works fine though

Would be nice to document it though, so ppl can make backups of their settings.
