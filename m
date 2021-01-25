From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: service.uwsgi not creating runDir directory
Date: Mon, 25 Jan 2021 12:55:11 +0000
Message-ID: <110691.c766796261@nixpkgs.nixlore.dev>
In-Reply-To: <110691@nixpkgs.nixlore.dev>
References: <110691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110691#issuecomment-766796261
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is what `RuntimeDirectory` would do, which is **far** superior. It comes at a cost, though... `RuntimeDirectory` can only create directories under `/run`, like `/run/uwsgi`, etc... "Worth it" in my opinion, though.
