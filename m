From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Fri, 10 Dec 2021 13:39:02 +0000
Message-ID: <148541.c990982059@nixpkgs.nixlore.dev>
In-Reply-To: <148541@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#issuecomment-990982059
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The config files are now completely generated at build-time and then only linked in place at run-time.
One thing seems to have broken, now that the config files are read only. The "requires input" prompt in the web-ui no longer shows up when it should, and instead the user has to use the command tab with the input command.

Upstream is working on a fix, and I've also applied a temporary workaround. So that works now as well!
