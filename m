From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angr: don't override unicorn
Date: Thu, 22 Apr 2021 08:01:21 +0000
Message-ID: <120113.c824630253@nixpkgs.nixlore.dev>
In-Reply-To: <120113@nixpkgs.nixlore.dev>
References: <120113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120113#issuecomment-824630253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The reason is that you can't have two versions of the same Python package in $PYTHONPATH.

That would mean we would need to remove any package with multiple versions in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix. That would include arrow_1, dnspython_1, foundationdb, wxPython_4_0 and more.

And that information would also belong into the pull request message.

Also if the information isn't written down there is a chance that I don't know it.

Also the PR with this change was open like that since two weeks and no one else took a look at it which knew that information.

> It's fine for e.g. pytest since that's not in propagatedBuildInputs.

This also needs to be written down especially for pytest-* packages.

> learning about the Nix ecosystem. 

Thats quite a bold statement. I am using nix since November 2020 (!) with no experience in functional languages.
