From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qownnotes: add tests
Date: Fri, 16 Jun 2023 12:33:34 +0000
Message-ID: <237933.c1594606416@nixpkgs.nixlore.dev>
In-Reply-To: <237933@nixpkgs.nixlore.dev>
References: <237933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237933#issuecomment-1594606416
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `passthru.tests`  can help us automatically trigger this test when upgrading the package
An example is: https://github.com/NixOS/nixpkgs/blob/4c8ca604aef8204145c185c89cc52ee54dd7fc1a/pkgs/applications/window-managers/cage/default.nix#LL43C2-L43C18
