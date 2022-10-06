From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Thu, 06 Oct 2022 01:52:34 +0000
Message-ID: <189539.c1269203698@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1269203698
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's two small but nice QoL changes.

# `buildNpmPackage`
- `meta.platforms` is set to `nodejs.meta.platforms` by default, which brings us in line with other builders.
- `dontStrip` is set to true by default. Stripping takes way too long for no benefit with the amount of files required by a typical Node project.
