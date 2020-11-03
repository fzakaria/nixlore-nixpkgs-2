From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.13 -> 0.3.15
Date: Tue, 03 Nov 2020 12:53:53 +0000
Message-ID: <102514.c721098316@nixpkgs.nixlore.dev>
In-Reply-To: <102514@nixpkgs.nixlore.dev>
References: <102514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102514#issuecomment-721098316
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fake pulse server is not meant to be usable quite yet and should be disabled: https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/360

This PR should be changed to disable it or wait for that next release this week mentioned in that issue. Then again getting the NixOS module stuff in order would be nice, so it is ready to go as soon as upstream dares to enable it by default again.
