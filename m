From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguard-dnsproxy: init
Date: Fri, 07 Jan 2022 19:27:00 +0000
Message-ID: <153799.c1007677758@nixpkgs.nixlore.dev>
In-Reply-To: <153799@nixpkgs.nixlore.dev>
References: <153799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153799#issuecomment-1007677758
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] I do wonder if just `dnsproxy` could be a better name - it appears to be the official name of the project, doesn't conflict with anything, [..]

Initially I did that but then I realized there's also a `dnscrypt-proxy2` already so adding a `dnsproxy` seemed like it could be confusing.

>  and "adguard" to me implies some sort of adblocking functionality which this does not provide.

The `mkEnableOption` explains what this module provides so it's probably okay~
