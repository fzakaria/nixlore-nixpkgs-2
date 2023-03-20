From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Mon, 20 Mar 2023 19:02:56 +0000
Message-ID: <221547.c1476783622@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1476783622
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais additionally, re the darwin-aarch64 test failure, looks like its timing out at one hour. the test it's timing out on, number 398/648, is also one of the test that times out at 1500s on its own -- i suspect that unless there's some way to remove these long timeout tests, aarch64's going to always fail at 1 hour going forward.
