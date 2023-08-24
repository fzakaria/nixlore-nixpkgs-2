From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Thu, 24 Aug 2023 13:26:26 +0000
Message-ID: <251162.r1593568130@nixpkgs.nixlore.dev>
In-Reply-To: <251162@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#pullrequestreview-1593568130
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please split up your changes into two commits that follow the [commit message convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions). Something along the lines of:

- seatd: update meta.description
- nixos/seatd: init

It would also be nice if you could add a small test, verifying that the module works. If you need any help creating this test, don't hesitate to reach out!
