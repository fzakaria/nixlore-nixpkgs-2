From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfdyndns: dynamic user and loadcredential
Date: Thu, 14 Sep 2023 02:57:58 +0000
Message-ID: <254555.c1718689637@nixpkgs.nixlore.dev>
In-Reply-To: <254555@nixpkgs.nixlore.dev>
References: <254555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254555#issuecomment-1718689637
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada, I'll amend my previous statement, the binary only prints if it skips a record if `RUST_LOG` is set to info, which apparently is not the default in the version in nixpkgs, so no output is fine after all, assuming your record didn't need updating.
