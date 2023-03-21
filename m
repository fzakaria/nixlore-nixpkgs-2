From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: convert complicated fetchzip to stdenvNoCC
Date: Tue, 21 Mar 2023 15:09:25 +0000
Message-ID: <222355.c1478011314@nixpkgs.nixlore.dev>
In-Reply-To: <222355@nixpkgs.nixlore.dev>
References: <222355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222355#issuecomment-1478011314
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Motivation?

Some fetchzips are packaged directly from tarballs, and should be given pname and version, but I don't want to pass them through fetchzip. Rewriting them using stdenvNoCC feels more standard.

Other fetchzips have postFetch, which is discouraged (#210832) and should be replaced whenever possible.

Anyway, this PR is clearly not ready for review as is. I will break it down into PRs / commits for each package when I have time.
