From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Sun, 16 Jan 2022 14:32:48 +0000
Message-ID: <154764.c1013886908@nixpkgs.nixlore.dev>
In-Reply-To: <154764@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#issuecomment-1013886908
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I found what caused the mass rebuild: dnspython.

I followed your advice and split all packages from this PR into several smaller PR's. 
Unfortunately, the update of wtforms breaks 5 packages (see #155221). Should I add a wtforms version 3 and add an alias? All of those packages depend on upstream fixes. Some date over half a year ago with no real progress..

I opened the PR for dnspython against staging, due to the potential mass rebuild.

If you are fine with the changes so far, I can rebase this commit to only contain the pgadmin4 package.
