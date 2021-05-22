From: "ben0x539" <ben0x539@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi-retroarch-advanced-launchers: take `lib` arg
Date: Sat, 22 May 2021 07:11:44 +0000
Message-ID: <123624.c846366785@nixpkgs.nixlore.dev>
In-Reply-To: <123624@nixpkgs.nixlore.dev>
References: <123624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123624#issuecomment-846366785
X-GitHub-Login: ben0x539
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. I assume this was missed in the treewide `stdenv.lib -> lib` PR for the same reason [described here](https://github.com/NixOS/nixpkgs/pull/109455#issuecomment-762287786).

Yeah. I'm mostly confused because I didn't understand the mechanism that prevents it from being evaluated and why it then did get evaluated for me.
