From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldb: Add Lua support
Date: Thu, 22 Sep 2022 12:37:10 +0000
Message-ID: <190908.c1254963489@nixpkgs.nixlore.dev>
In-Reply-To: <190908@nixpkgs.nixlore.dev>
References: <190908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190908#issuecomment-1254963489
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe you have to add this to all LLVM version folders that you want this change to affect, though I'm not sure if this should be retroactively added to *all* of them (maybe just the default + latest)?
