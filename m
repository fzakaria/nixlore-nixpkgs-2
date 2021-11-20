From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Fix shellcheck SC2148 and SC1008
Date: Sat, 20 Nov 2021 00:03:30 +0000
Message-ID: <146601.r811763436@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601#pullrequestreview-811763436
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there are probably more files which are sh or are vendored and shouldn't be modified.

Also some of those would probably benefit by having ``#!/usr/bin/env bash`` instead.

---

alternative suggestion: we enforce a shellcheck check for all changed files and forbid that it is broken.
