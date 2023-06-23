From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix projectReferences in buildDotnetModule
Date: Fri, 23 Jun 2023 12:06:31 +0000
Message-ID: <239352.c1604189166@nixpkgs.nixlore.dev>
In-Reply-To: <239352@nixpkgs.nixlore.dev>
References: <239352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239352#issuecomment-1604189166
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This didn't work as described in the docs, because mkNugetSource expects the packages to be in the root of the paths provided (package outputs), but packNupkg puts them in $out/share.

This should already be fixed by #234235; Do you have an minimal example project that can reproduce that issue?
