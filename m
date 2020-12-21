From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix compiling and linking the php plugin in uwsgi
Date: Mon, 21 Dec 2020 16:26:12 +0000
Message-ID: <97536.c749060589@nixpkgs.nixlore.dev>
In-Reply-To: <97536@nixpkgs.nixlore.dev>
References: <97536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97536#issuecomment-749060589
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, while you're at it: can you add the test to `passthru.tests`? (See 8ff681a7caeec1b6138f03242823ec95983a066c for an example)
It makes the CI (ofBorg) automatically run the test when the uwsgi package is updated.
