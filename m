From: "boeyms" <boeyms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxkit: Fix building on Darwin
Date: Sun, 26 Mar 2023 13:04:41 +0000
Message-ID: <216466.rc1148550676@nixpkgs.nixlore.dev>
In-Reply-To: <216466.rc1147676322@nixpkgs.nixlore.dev>
References: <216466@nixpkgs.nixlore.dev> <216466.rc1147676322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216466#discussion_r1148550676
X-GitHub-Login: boeyms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch b/pkgs/development/tools/misc/linuxkit/support-apple-11-sdk.patch

@wegank I'll work on raising PR against https://github.com/Code-Hex/vz, but even if it is accepted there, the owners of https://github.com/linuxkit/linuxkit would then have to update the version of github.com/Code-Hex/vz that they vendor in before we could avoid this patch.  (Well, that or the minimum supported SDK for Nixpkgs on Darwin would have to be raised to macOS 12.)

I guess it's up to either yourself or the other maintainers as to whether or not to insist on waiting for if and when that happens.
