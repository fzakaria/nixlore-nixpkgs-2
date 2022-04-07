From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Thu, 07 Apr 2022 13:24:44 +0000
Message-ID: <147036.c1091734271@nixpkgs.nixlore.dev>
In-Reply-To: <147036@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#issuecomment-1091734271
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `result` gitignore change isn't necessary after all. The gitignore file is only relevant for files that aren't tracked already, so once the `result` directory of the python package is tracked, it doesn't matter anymore.
