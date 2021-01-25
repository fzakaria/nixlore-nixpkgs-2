From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: py2 -> py3, add manpage and run tests
Date: Mon, 25 Jan 2021 08:42:37 +0000
Message-ID: <110744.c766651619@nixpkgs.nixlore.dev>
In-Reply-To: <110744@nixpkgs.nixlore.dev>
References: <110744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110744#issuecomment-766651619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using python3Packages in python-modules is not allowed because it breaks multiple python versions. Use ``disabled = isPyXX;`` instead.
