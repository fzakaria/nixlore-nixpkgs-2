From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libthreadar: 1.3.5 -> 1.4.0
Date: Wed, 16 Mar 2022 15:04:02 +0000
Message-ID: <164403.c1069226958@nixpkgs.nixlore.dev>
In-Reply-To: <164403@nixpkgs.nixlore.dev>
References: <164403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164403#issuecomment-1069226958
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for triage propose, does this needs to be merged together with #164353 (or shall we cherry-pick the changes there)? I really don't know about this package and probably cannot review this.

Looks like ofborg's timeout is due to some of the dependencies are not built yet. If you need to get a ofborg build maybe you can try again later.

@ofborg eval
