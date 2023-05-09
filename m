From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Tue, 09 May 2023 15:20:18 +0000
Message-ID: <230821.c1540369949@nixpkgs.nixlore.dev>
In-Reply-To: <230821@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#issuecomment-1540369949
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds now, but since 3.0 the repo seems to have node dependencies specified, probably for some frontend build

https://github.com/opencast/pyCA/blob/v4.5/package.json

They could be built using `buildNpmPackage`, if they are needed.
