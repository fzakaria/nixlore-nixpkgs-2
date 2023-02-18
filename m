From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] transmission: patch to load legacy openssl provider
Date: Sat, 18 Feb 2023 15:19:00 +0000
Message-ID: <216953.c1435698458@nixpkgs.nixlore.dev>
In-Reply-To: <216953@nixpkgs.nixlore.dev>
References: <216953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216953#issuecomment-1435698458
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> on the latest nixpkgs unstable

Hm. Can you verify if #209341 was included in that?

Because transmission has been working fine for me. Then again, I'm (basically) on the nixos-22.11-small branch.

In any case, there's a discussion to be had if this PR the preferred solution over what we currently have, but leaving what I added in #209341 and adding this PR does seem redundant.
