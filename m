From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: add impure-cmds
Date: Thu, 04 Feb 2021 23:51:22 +0000
Message-ID: <109626.c773679822@nixpkgs.nixlore.dev>
In-Reply-To: <109626@nixpkgs.nixlore.dev>
References: <109626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109626#issuecomment-773679822
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm... I understand that from a bootstrap perspective, "sudo" would need to be owned by uid 0 and have the setuid bit set to do anything useful.

Would people be opposed to add a 2nd alias to all-packages.nix that still makes it available for darwin?
(Just to make sure it still compiles, or if people want to manually set the right permissions or other horrible things)

Not sure if there's any precedence for that.
