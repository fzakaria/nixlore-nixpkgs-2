From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lighthouse: 3.2.1 -> 3.3.0
Date: Wed, 07 Dec 2022 18:12:56 +0000
Message-ID: <204855.c1341375139@nixpkgs.nixlore.dev>
In-Reply-To: <204855@nixpkgs.nixlore.dev>
References: <204855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204855#issuecomment-1341375139
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build times out when running tests on Darwin because the build itself is very slow, but timing out is as good a signal as we can get from CI since it means it passed the point where it was breaking before.
