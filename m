From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.deezer-python: init at 2.2.2
Date: Mon, 19 Apr 2021 22:52:59 +0000
Message-ID: <119892.r639369707@nixpkgs.nixlore.dev>
In-Reply-To: <119892@nixpkgs.nixlore.dev>
References: <119892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119892#pullrequestreview-639369707
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream repo contains [tests](https://github.com/browniebroke/deezer-python/tree/main/tests). The source be pull from GitHub and the tests executed if possible.

If not then add `doCheck = false;`.
