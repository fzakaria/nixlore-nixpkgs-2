From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.pantheon "Login with elementary-greeter" subtest is flaky
Date: Tue, 14 Mar 2023 07:22:52 +0000
Message-ID: <211366.c1467522257@nixpkgs.nixlore.dev>
In-Reply-To: <211366@nixpkgs.nixlore.dev>
References: <211366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211366#issuecomment-1467522257
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing since the tests are [running fine so far](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.pantheon.x86_64-linux/all), it looks like this should be something to be solved on upstream

- looks like it does look flaky... https://github.com/elementary/greeter/issues/495
- and... there is also an issue for the mouse position: https://github.com/elementary/greeter/issues/641
