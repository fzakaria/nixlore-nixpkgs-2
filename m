From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: fix packages that use poetry as build backend to use poetry-core
Date: Wed, 06 Jan 2021 20:38:15 +0000
Message-ID: <103325.c755657639@nixpkgs.nixlore.dev>
In-Reply-To: <103325@nixpkgs.nixlore.dev>
References: <103325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103325#issuecomment-755657639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both of these should be built using poetry, since their tests are only available when pulling from Git.

- https://github.com/thebigmunch/audio-metadata/pull/41
- https://github.com/thebigmunch/tbm-utils/issues/2
