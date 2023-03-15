From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 09:43:06 +0000
Message-ID: <221251.c1469675421@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1469675421
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this PR I see now timeouts like this. [...]

The diff removes all the parameters, so these serial devices don't show up.
