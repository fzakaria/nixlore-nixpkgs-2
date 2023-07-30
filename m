From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Sun, 30 Jul 2023 13:51:58 +0000
Message-ID: <245433.c1657179143@nixpkgs.nixlore.dev>
In-Reply-To: <245433@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#issuecomment-1657179143
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m guessing that it worked for me due to the globally installed qt leaking in (I only did a launch test via the launcher).

Could you try with:
┌────
│ {
│   dontWrapQtApps = stdenv.isDarwin;
│ }
└────
