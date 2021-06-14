From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/borgbackup: Document wrapper script and show excludes file path
Date: Mon, 14 Jun 2021 13:49:26 +0000
Message-ID: <107938.c860700079@nixpkgs.nixlore.dev>
In-Reply-To: <107938@nixpkgs.nixlore.dev>
References: <107938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107938#issuecomment-860700079
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, I don't think having environment variables for every option is unreasonable. Perhaps upstream has strong opinions on the subject (and that's their prerogative), but it's not a fundamentally wrong course of action, especially for things meant to run automatically on a server. Environment for configuration is one of the tenets of 12-factor apps, after all.
