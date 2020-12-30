From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sympy: 1.6.2 -> 1.7.1
Date: Wed, 30 Dec 2020 22:56:14 +0000
Message-ID: <107663.c752782842@nixpkgs.nixlore.dev>
In-Reply-To: <107663@nixpkgs.nixlore.dev>
References: <107663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107663#issuecomment-752782842
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, ofBorg only builds the package itself by default. Building all reverse-dependencies of every PR would take too much resources. Its possible to tell ofBorg to build additional packages, but in this case it would most likely time out.
