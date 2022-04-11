From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Mon, 11 Apr 2022 09:06:59 +0000
Message-ID: <147307.c1094768489@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1094768489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since that's happening in servfile.py as opposed to test_servefile.py, should we add them to propagatedBuildInputs?

Probably hardcoding the path is easier.

hmmmm... Then just skip those tests if they are so particular about things
