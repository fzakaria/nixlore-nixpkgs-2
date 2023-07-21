From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.cnvkit: Change to use pytest and build on current master
Date: Fri, 21 Jul 2023 14:48:01 +0000
Message-ID: <231118.c1645710337@nixpkgs.nixlore.dev>
In-Reply-To: <231118@nixpkgs.nixlore.dev>
References: <231118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231118#issuecomment-1645710337
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been able to work on this some, but we seem to have come across a couple of problems: first, while the author of pomegranate does seem to have fixed the tests so that most of them now work, there is one test which fails because there's a function which isn't working properly, at least not on my machine. Second, `cnvkit` has now pinned pomegranate version `0.14.8` because the new `1.0.0` series is a refactor.

I do not have the knowhow to dig into the first one and the second one is a matter of policy. What would be the best thing to do here?
