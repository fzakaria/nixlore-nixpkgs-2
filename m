From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writers: use `callPackages` to import sub-groups of writers
Date: Fri, 28 Jul 2023 01:44:47 +0000
Message-ID: <245785.c1654852738@nixpkgs.nixlore.dev>
In-Reply-To: <245785@nixpkgs.nixlore.dev>
References: <245785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245785#issuecomment-1654852738
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you just complaining about splicing in general? I don't see what those issues specifically have to do with this case. Could you provide an example that is still broken with this PR?

Just to clarify, splicing was working fine with `writeNginxConfig` until #244835 broke it. This PR is necessary to restore functionality that was working fine until a few days ago.
