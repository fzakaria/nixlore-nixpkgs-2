From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: govulncheck-db
Date: Tue, 13 Jun 2023 09:29:25 +0000
Message-ID: <237338.c1588907336@nixpkgs.nixlore.dev>
In-Reply-To: <237338@nixpkgs.nixlore.dev>
References: <237338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237338#issuecomment-1588907336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since this is more or less static data

No, it isn't. If the db is not updated you will not receive new advisories and constantly bumping the db in nixpkgs creates an unreasonable amount of noise. Also backporting the bumps to stable creates more work.

If you want to run the check in flake check I would recommend to download the db yourself or you run the checks in a none sandboxed environment.
