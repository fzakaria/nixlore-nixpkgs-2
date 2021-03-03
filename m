From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Wed, 03 Mar 2021 19:29:18 +0000
Message-ID: <115011.r603267425@nixpkgs.nixlore.dev>
In-Reply-To: <115011@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#pullrequestreview-603267425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> I don't understand what "could not find commit" is supposed to mean. As far as I can tell it's set up exactly like `crystal2nix`, which builds without issue.

Does it try to access git information? They are not available by default. You can either patch it or add ``leaveDotGit = true;`` to the github fetcher.
