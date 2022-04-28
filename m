From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Thu, 28 Apr 2022 16:55:21 +0000
Message-ID: <170283.c1112441428@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1112441428
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the ease of contributing packages to Nixpkgs is one of its greatest strengths. However, it creates fertile ground to bring issues like this to the forefront by making the situation possible.

Sorry if I'm stepping outside of my lane by commenting here, but doesn't this sort of offer a tidy solution to this problem?

Namely: if it's so easy for users to package things for inclusion within nixpkgs **and** layer their own packages on top of nixpkgs snapshots, then is it really so unreasonable to err on the side of removing software which is contentious within the community (according to the agreed-upon Code of Conduct that contributors would be held to, themselves)?

Anyone who is inconvenienced by this would be able to trivially include such a package by writing a derivation of their own.
