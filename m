From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between multiple packages' LICENSE file
Date: Fri, 15 Sep 2023 05:56:05 +0000
Message-ID: <254265.c1720718359@nixpkgs.nixlore.dev>
In-Reply-To: <254265@nixpkgs.nixlore.dev>
References: <254265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254265#issuecomment-1720718359
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So now there is two questions:
 - why does HM treat this warning as an error?
 - why does the environment builder try to merge these files, even though they aren't in one of the special dirs (`bin`, `lib`, etc?)
