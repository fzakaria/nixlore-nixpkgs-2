From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu-utils: remove qemu dependency
Date: Sun, 03 Jul 2022 10:37:18 +0000
Message-ID: <179138.c1173056123@nixpkgs.nixlore.dev>
In-Reply-To: <179138@nixpkgs.nixlore.dev>
References: <179138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179138#issuecomment-1173056123
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, looks like it's the same as in https://github.com/NixOS/nixpkgs/pull/162473#issuecomment-1058517696, so it should be fine to use remove-references-to.  Please add `disallowedRequisites = [ qemu ];` and then this LGTM.
