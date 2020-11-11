From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Wed, 11 Nov 2020 19:09:05 +0000
Message-ID: <103138.c725606507@nixpkgs.nixlore.dev>
In-Reply-To: <103138@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#issuecomment-725606507
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just forced push a fix for some issues I noticed:

1. Add `aarch64` support. It's a bindist, we need to fetch a different distribution dependending of the target arch (for x compilation). Thanks to Flokli for the help.
2. Added a read-only option pointing to the state directory.
3. Added a guard making sure we're running on a aarch64 or x86-64 system for the tests.
