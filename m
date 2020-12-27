From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/uwsgi: fix compiling and linking the php plugin in uwsgi
Date: Sun, 27 Dec 2020 14:19:15 +0000
Message-ID: <107403.c751473121@nixpkgs.nixlore.dev>
In-Reply-To: <107403@nixpkgs.nixlore.dev>
References: <107403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107403#issuecomment-751473121
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A new feature? It just fixes something that worked like a charm in 20.03 and
is broken in 20.09, it doesn't add any new functionality. It isn't a
new, incompatible, release of uwsgi. If you don't need the PHP module
nothing will change for you.

You're right, I wasn't aware the php was there before this PR...
It should be backported, then. I'll open a PR for this soon.
