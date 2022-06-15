From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-generate-config: Add nixpkgs.hostPlatform to hardware-configuration.nix
Date: Wed, 15 Jun 2022 15:06:21 +0000
Message-ID: <177672.r1007676779@nixpkgs.nixlore.dev>
In-Reply-To: <177672@nixpkgs.nixlore.dev>
References: <177672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177672#pullrequestreview-1007676779
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks good, a couple of questions:

1. Shouldn't `localSystem` get deprecated too?
2. Add a `lib.warn` to the deprecated items?
3. Add something to the release notes?

Reviewed-by: lovesegfault <lovesegfault@users.noreply.github.com>
