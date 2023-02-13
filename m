From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elm-pages: 2.1.11 -> 2.1.12
Date: Mon, 13 Feb 2023 18:28:00 +0000
Message-ID: <216173.c1428449610@nixpkgs.nixlore.dev>
In-Reply-To: <216173@nixpkgs.nixlore.dev>
References: <216173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216173#issuecomment-1428449610
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the problem is that the tool copies the file from store without changing the permissions? This seems to be common issue with nodejs tools. Workaround is to fix permissions manually.
