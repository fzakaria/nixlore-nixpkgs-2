From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 10 Jun 2022 02:18:02 +0000
Message-ID: <176158.c1151844859@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#issuecomment-1151844859
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either way as said at the end of my previous comment this is still an improvement: I'm happy with just a symlink for now, but a cleanup should be discussed/planned/whatever. I don't care if this happens in this PR or an issue or directly in a later PR.

How about merging this PR now, then we could
- polish bcc's symlinking (looks overly complicated)
- check with upstream about a CMake variable to specify an installation directory
- introduce the same breaking change for bpftrace and bcc in nixpkgs at the same time.
