From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 09 Dec 2022 17:30:55 +0000
Message-ID: <204023.c1344575445@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1344575445
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure why Python 2 gets a different treatment. We are basically doing the same thing as we do with `openjdk` here, marking outdated versions as EOL and only allowing it for build purposes.

Resholve uses Python 2 at runtime.
And its [readme](https://github.com/abathur/resholve#diy) explains how to use resholve outside of Nixpkgs. In that case, the Python 2 code could even be run on untrusted input.
