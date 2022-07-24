From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: 1.7.2731 -> 1.7.3113
Date: Sun, 24 Jul 2022 08:58:27 +0000
Message-ID: <177399.c1193275868@nixpkgs.nixlore.dev>
In-Reply-To: <177399@nixpkgs.nixlore.dev>
References: <177399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177399#issuecomment-1193275868
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I don't want to do a `pcsx2-qt` is, since `pcsx2` is eventually getting the Qt interface, that means removing and aliasing `pcsx2-qt` when that happens.
So, unless it's going to be a long time before that, I don't think it's worth it.

By the way, when do you think `pcsx2` should migrate to Qt? Feature parity? Removal of the wx AppImage from their CI? Version 1.8?
