From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 01 Feb 2021 06:44:37 +0000
Message-ID: <105439.c770613750@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-770613750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sure, but who makes the call? Is it up to the maintainer or is purely your concern around saving build time?

If the problem happens with libraries it is usually pretty easy to decide because something has a hard dependency on a specific version.

The call is usually on the maintainer if two versions should be maintainers. 

Right now a lot of hashes are changing when bazel updates. Would that cause problems when Darwin uses another version? If so I would suggest to mark it broken for now.
