From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 1.16 -> 2.0
Date: Sat, 15 Jan 2022 11:42:42 +0000
Message-ID: <152163.c1013667579@nixpkgs.nixlore.dev>
In-Reply-To: <152163@nixpkgs.nixlore.dev>
References: <152163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152163#issuecomment-1013667579
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, due to https://github.com/NixOS/nixpkgs/issues/86299 preventing zig from working, this update would prevent mac users from using ncdu which is a major regression for me and many others who often use this tool.

We would have to keep the old ncdu around and make it default for mac users if we don't want to regress. This might be a good idea anyways since the ncdu 2.0 introduces new features like color some users might not want.

@toonn do you know whether the system libraries issue will be resolved any time soon?
