From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.tests.tkinter: init
Date: Sat, 12 Aug 2023 19:50:06 +0000
Message-ID: <247868.r1575385508@nixpkgs.nixlore.dev>
In-Reply-To: <247868@nixpkgs.nixlore.dev>
References: <247868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247868#pullrequestreview-1575385508
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach looks good to me. One suggestion: could we move this test later into the integration test section? It looks like that was created for package set tests, and we can get rid of all of the environment stuff, and maybe even creating the dummy output (I'm not sure about that last part).
