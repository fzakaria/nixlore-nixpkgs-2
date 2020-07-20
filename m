From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stretchly: 0.21.1 -> 1.0.0
Date: Mon, 20 Jul 2020 15:53:17 +0000
Message-ID: <93530.c661125544@nixpkgs.nixlore.dev>
In-Reply-To: <93530@nixpkgs.nixlore.dev>
References: <93530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93530#issuecomment-661125544
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds fine, but when running this, I get this error on the command line:
```
[3136:0721/005113.641970:ERROR:buffer_manager.cc(488)] [.DisplayCompositor]GL ERROR :GL_INVALID_OPERATION : glBufferData: <- error from previous GL command
```
I also get a popup that says there was some sort of JavaScript error.

I don't have the time to debug this, but anyone else is welcome to try to figure out what the fix for this would be.
