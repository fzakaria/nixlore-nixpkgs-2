From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pygments: 2.5.2 -> 2.6.1
Date: Mon, 08 Jun 2020 23:47:41 +0000
Message-ID: <89845.c640945522@nixpkgs.nixlore.dev>
In-Reply-To: <89845@nixpkgs.nixlore.dev>
References: <89845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89845#issuecomment-640945522
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just noticed this is a major breaking change. Wondering how to tackle this.

If there's a use case for the python2 (some application uses it), then it will be worthwhile to freeze the package for the application.

Ideally there would be no uses cases for python2, mentioned above.
