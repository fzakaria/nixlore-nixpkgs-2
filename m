From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Sun, 16 Jan 2022 18:30:34 +0000
Message-ID: <152163.c1013927898@nixpkgs.nixlore.dev>
In-Reply-To: <152163@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#issuecomment-1013927898
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, due to #86299 preventing zig from working, this update would prevent mac users from using ncdu which is a major regression for me and many others who often use this tool.

This issue looks like it has been fixed in zig 0.9.0. Let me confirm this...

Edit: oops, never mind, I thought that was a zig issue for a moment :sweat_smile: 

Edit2: OK but I am curious why this issue would prevent Zig from working. Zig minimally depends on the system that it runs on, and thus tends to work regardless of weird system configurations. What's the issue specifically?
