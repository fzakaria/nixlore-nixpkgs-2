From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Tue, 15 Nov 2022 10:55:05 +0000
Message-ID: <197254.c1315138103@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1315138103
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think at that point you must be intentionally trying to break the system ;)
> 
> I'm not actually sure you could escape that if you wanted to. The fstab format isn't exactly a flexibly one.

Well the state after this pr is arguably more correct than before, so this should not be blocked by such considerations. Still looking at `man fstab`, I am a bit surprised by the lack of consideration there..
