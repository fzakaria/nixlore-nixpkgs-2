From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All faust software fails to build: impure path in link
Date: Wed, 09 Sep 2020 12:12:54 +0000
Message-ID: <97531.c689521815@nixpkgs.nixlore.dev>
In-Reply-To: <97531@nixpkgs.nixlore.dev>
References: <97531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97531#issuecomment-689521815
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending line in the faust source is probably: https://github.com/grame-cncm/faust/blob/d747fd13a7668f1479ec4a3f0a045667ca36df1e/tools/faust2appls/faust2jaqt#L172

Most faust compile scripts have that line. 

Would it make sense to patch mktemp?
