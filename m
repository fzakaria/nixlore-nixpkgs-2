From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xygrib: Fix build on darwin
Date: Sun, 29 Nov 2020 21:43:07 +0000
Message-ID: <105338.c735462914@nixpkgs.nixlore.dev>
In-Reply-To: <105338@nixpkgs.nixlore.dev>
References: <105338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105338#issuecomment-735462914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Runs, but icons are not displayed. You might want to add `qtsvg` to QT_PLUGIN_PATH.

The icons is already there but the cmake file is not installing it. Working on a fix.
