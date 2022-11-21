From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: remove qtwebkit
Date: Mon, 21 Nov 2022 13:35:20 +0000
Message-ID: <202024.c1322075710@nixpkgs.nixlore.dev>
In-Reply-To: <202024@nixpkgs.nixlore.dev>
References: <202024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202024#issuecomment-1322075710
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That is nice from a security perspective, however, but from a usability perspective, this PR actually breaks the teamviewer package which I don't think is a good idea...
> > Shouldn't we instead just mark `qtwebkit` as unsecure giving at least the possibility of whitelisting it?
> 
> Why would it break TeamViewer?

Ok, I think I misinterpreted your description + first comment then.

Is it that the breakage only occurs if the package is upgraded to latest (i.e.: no breakage with current version)?
