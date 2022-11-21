From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teamviewer: remove qtwebkit
Date: Mon, 21 Nov 2022 14:12:39 +0000
Message-ID: <202024.c1322125234@nixpkgs.nixlore.dev>
In-Reply-To: <202024@nixpkgs.nixlore.dev>
References: <202024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202024#issuecomment-1322125234
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, I think I misinterpreted your description + first comment then.
> 
> Is it that the breakage only occurs if the package is upgraded to latest (i.e.: no breakage with current version)?
> 
> 

Sorry, if I didn't describe it more clearly.
Yes. TeamViewer works in its current version (with the removal of `qtwebkit`), but fails with the newest version. 

This fails no matter what, though. So even without the remove of `qtwebkit` and only the version bump, it fails to start in the newest version. Something else must be amiss.
