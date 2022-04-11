From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/strings: optimise hasInfix function
Date: Mon, 11 Apr 2022 08:56:26 +0000
Message-ID: <168175.c1094747618@nixpkgs.nixlore.dev>
In-Reply-To: <168175@nixpkgs.nixlore.dev>
References: <168175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168175#issuecomment-1094747618
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @roberth Is this a common use case?

I used this in [Coricamu](https://github.com/danth/coricamu) to check some HTML for the presence of a particular tag, hence I began with a test relevant to that. OfBorg's evaluation performance report confirms there is at least some benefit for Nixpkgs.
