From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Thu, 24 Feb 2022 01:44:57 +0000
Message-ID: <160972.c1049411136@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1049411136
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NixOS test to test a non-dbus non-systemd version as well

I was under the impression that NixOS was rather inextricably intertwined with systemd.  I would happy to be wrong about that.

I can certainly see why NixOS needs process supervision.

If there are any efforts to make NixOS work with a different process supervisor (like s6, runit, daemontools) I would be interested in contributing to those efforts.  But I had been told that something like that was not particularly realistic, and would not be well received by the NixOS community.  I am not looking to stir up trouble.
