From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: Fix build when home dir of build user is not writable
Date: Fri, 12 Nov 2021 14:35:56 +0000
Message-ID: <144764.c967164449@nixpkgs.nixlore.dev>
In-Reply-To: <144764@nixpkgs.nixlore.dev>
References: <144764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144764#issuecomment-967164449
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request accepted in ansible-lint upstream https://github.com/ansible-community/ansible-lint/pull/1759

I can not reproduce the test failures on my local aarch64-darwin machine.

I've tried to read the test code, but I don't see why it would be related to the `HOME` env var.
