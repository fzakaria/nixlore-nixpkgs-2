From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: Add pyzmq as dependency to gr-zeromq
Date: Wed, 28 Jun 2023 13:42:00 +0000
Message-ID: <158070.c1611437997@nixpkgs.nixlore.dev>
In-Reply-To: <158070@nixpkgs.nixlore.dev>
References: <158070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158070#issuecomment-1611437997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing, as this is not a critical issue, and it is easily fixable by overriding gnuradio with an `pyzmq` to `extraPythonPackages`. Also there are merge conflicts now. Upstream also should enforce this policy in their cmake files. If they'll do that in their next release, we'll notice that as the build would fail.
