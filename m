From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `machinectl pull-tar` doesn't work anymore
Date: Fri, 06 May 2022 13:42:45 +0000
Message-ID: <108158.c1119637776@nixpkgs.nixlore.dev>
In-Reply-To: <108158@nixpkgs.nixlore.dev>
References: <108158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108158#issuecomment-1119637776
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in current master (systemd 250.4), this seems fixed.

I extended the test case, it now also invokes `machinectl pull-tar`, and verifies extracting works as expected.

PR up at https://github.com/NixOS/nixpkgs/pull/171822.
