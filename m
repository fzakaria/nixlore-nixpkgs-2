From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haveged: 1.9.2 -> 1.9.15
Date: Mon, 03 Jan 2022 17:32:32 +0000
Message-ID: <151123.r842914482@nixpkgs.nixlore.dev>
In-Reply-To: <151123@nixpkgs.nixlore.dev>
References: <151123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151123#pullrequestreview-842914482
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 151123` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  1 package built:

- haveged

---

I've tested the binary and it works fine.

I haven't tested the service module but it LGTM. No change in the user options so the changes are transparent.

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
