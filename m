From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdoptOpenJDK should build from source
Date: Wed, 01 Sep 2021 21:12:37 +0000
Message-ID: <136308.c910761723@nixpkgs.nixlore.dev>
In-Reply-To: <136308@nixpkgs.nixlore.dev>
References: <136308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136308#issuecomment-910761723
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm -- building from a pre-built binary just seems antithesis to what nixpkgs is trying to accomplish.
I understand the necessity of some bootstrap stuff which is a PITA but those derivations should likely be called out specifically in the bootstrap code (there's a special folder for bootstrap stuff?)
