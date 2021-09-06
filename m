From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: nix.sshServe: add write option
Date: Mon, 06 Sep 2021 18:13:21 +0000
Message-ID: <136703.c913798704@nixpkgs.nixlore.dev>
In-Reply-To: <136703@nixpkgs.nixlore.dev>
References: <136703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136703#issuecomment-913798704
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be more clear that you might want to add the user to trustedUsers.

When it's not trusted, users can't copy to the store of the machine.
