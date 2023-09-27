From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Wed, 27 Sep 2023 19:37:41 +0000
Message-ID: <256090.c1737970378@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1737970378
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada The error indicates that it is caused by this PR, yes.

But this PR changed the `sshd` config validation (i.e., the server side). Can you share your config for that?

I'm generally surprised here that the error appears to be caused by the `-f`.
