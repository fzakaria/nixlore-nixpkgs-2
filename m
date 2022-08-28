From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: 3.13.1 -> 3.14
Date: Sun, 28 Aug 2022 02:19:27 +0000
Message-ID: <188521.c1229359098@nixpkgs.nixlore.dev>
In-Reply-To: <188521@nixpkgs.nixlore.dev>
References: <188521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188521#issuecomment-1229359098
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixosTests.rss2email [fails](https://logs.nix.ci/?key=nixos/nixpkgs.188521&attempt_id=35b4cff4-0ce7-4225-8ce2-1447efc0deb6) and ~~seems to be a [regression](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.rss2email.x86_64-linux).~~ flaky test?

@ofborg test rss2email
