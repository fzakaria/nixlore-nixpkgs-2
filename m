From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] nixos/tests/consul: stop consul cleanly
Date: Sun, 02 Apr 2023 22:57:32 +0000
Message-ID: <223571.c1493460080@nixpkgs.nixlore.dev>
In-Reply-To: <223571@nixpkgs.nixlore.dev>
References: <223571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223571#issuecomment-1493460080
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we get this merged, please?

The flaky-ness of the test can be seen here:
https://hydra.nixos.org/job/nixos/release-21.11/nixos.tests.consul.x86_64-linux
vs
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.consul.x86_64-linux (starting with run [214178625](https://hydra.nixos.org/build/214178625))

Edit: oops, I linked to 21.11 :roll_eyes:. To my surprise, the flakyness isn't as prevalent in [22.11](https://hydra.nixos.org/job/nixos/release-22.11/nixos.tests.consul.x86_64-linux) as in unstable. No idea why.
