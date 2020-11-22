From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ledgerwallet: init at 0.1.2
Date: Sun, 22 Nov 2020 06:11:11 +0000
Message-ID: <104506.r536030055@nixpkgs.nixlore.dev>
In-Reply-To: <104506@nixpkgs.nixlore.dev>
References: <104506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104506#pullrequestreview-536030055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I needed to fetch [`0cc95f6` (#102306)](https://github.com/NixOS/nixpkgs/pull/102306/commits/0cc95f6b1937383118507c6ae549d210f96cea75) and https://github.com/NixOS/nixpkgs/pull/104565 to be able to build it on darwin.

Also can you add a ``pythonImportsCheck``? The package does not ship any tests so we make sure it can at least be imported.
