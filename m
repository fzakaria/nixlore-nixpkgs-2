From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 11:35:46 +0000
Message-ID: <256090.c1725330708@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725330708
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem, I think that there is a small discussion required on how to handle the other parameters.

It's also not entirely clear to me why we need the `-T` flag here, but without it, `sshd` won't take the parameters supplied with `-C`, not solving the problem.
