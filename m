From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 13:59:00 +0000
Message-ID: <175649.c1344341109@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1344341109
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a fundamental blocker

- [x] review
  - this is a good change. It might break a build for someone, but t has been manually tested to the largest reasonable degree by building packages without the opt-in.
- [x] tests :metal:  
- [x] documentation

> is there anything fundamentally wrong

Nothing that I could find. This gets my approval after the documentation suggestions are implemented.
