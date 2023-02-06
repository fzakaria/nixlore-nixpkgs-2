From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nushell0_75: init at 0.75.0
Date: Mon, 06 Feb 2023 10:02:36 +0000
Message-ID: <214904.c1418817311@nixpkgs.nixlore.dev>
In-Reply-To: <214904@nixpkgs.nixlore.dev>
References: <214904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214904#issuecomment-1418817311
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is a lot shared between `{default,75}.nix`, so we could fork off a generic derivation, merge that to `master`, then backport it here, but I was keen to keep this stupid simple.

if there is interest in doing this for all the other incompatible releases, `0.{72,73,74}`, I would be happy to do that here too.
