From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dbus: support dbus-broker
Date: Tue, 23 Feb 2021 09:44:45 +0000
Message-ID: <112879.c784042137@nixpkgs.nixlore.dev>
In-Reply-To: <112879@nixpkgs.nixlore.dev>
References: <112879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112879#issuecomment-784042137
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we already hard code `dbus-run-session` path in `gdm` since https://github.com/NixOS/nixpkgs/commit/bcf3872cba1a83235a4785bd512676d65c54e9a8 right?
From a quick grep through nixpkgs, there are quite a few other occurrences of `dbus-run-session` though.. is the plan to hard code all of them?
