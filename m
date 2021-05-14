From: "ahldr" <ahldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Fri, 14 May 2021 15:29:51 +0000
Message-ID: <122315.c841316373@nixpkgs.nixlore.dev>
In-Reply-To: <122315@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#issuecomment-841316373
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually requires [zkgroup](https://github.com/signalapp/zkgroup) for full functionality, which according to docs should be embedded into signal-cli itself, so I'll have a look at doing that.
Otherwise, it's having a hard time finding libsignal-client, which as far as I'm aware should be installed with at least one of signal-cli or libsignal-protocol-c, but it can't find it even when both are supplied in propagatedBuildInputs. I'll do some more digging, but this is not ready to be merged yet.

cc @ivan @erictapen
