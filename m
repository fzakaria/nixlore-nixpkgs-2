From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Sun, 08 Jan 2023 01:31:16 +0000
Message-ID: <208412.c1374681138@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1374681138
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> builds GCC three times (not twice).

Well, technically the third build is a test -- for comparison with stage2.  The stage2 compiler is the finished product; the stage3 compiler is only built as a sanity check.  It really ought to be part of the `checkPhase` rather than the `buildPhase` but I guess nobody's done that yet.
