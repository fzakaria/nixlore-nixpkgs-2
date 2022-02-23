From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit unable to handle repositories at `file:///` URLs
Date: Wed, 23 Feb 2022 15:01:29 +0000
Message-ID: <161282.c1048875063@nixpkgs.nixlore.dev>
In-Reply-To: <161282@nixpkgs.nixlore.dev>
References: <161282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161282#issuecomment-1048875063
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there is no good reason for nixpkgs itself why they should.

Nor would it be a good practice for most other projects to rely on their devs' filesystem layouts.

There isn't really much Nixpkgs can do outside the build sandbox, but the good news is that Nix itself has a `builtins.fetchGit` function that you could use.
