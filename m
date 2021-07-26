From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Mon, 26 Jul 2021 19:37:00 +0000
Message-ID: <127389.c886972581@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-886972581
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke some of my global shortcut keys.

This was just for KRunner, and it was due to some stale entries in `~/.config/kglobalshortcutsrc`. It was quick to fix from System Settings by deleting the stale entries, but I don't know how we would avoid it in the first place.
