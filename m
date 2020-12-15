From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin stdenv can't bootstrap on macOS 11.0 Big Sur
Date: Tue, 15 Dec 2020 22:48:19 +0000
Message-ID: <104580.c745615801@nixpkgs.nixlore.dev>
In-Reply-To: <104580@nixpkgs.nixlore.dev>
References: <104580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104580#issuecomment-745615801
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That error has nothing to do with the issue described here, firstly none of the initial compatibility changes have been backported to 20.09. Secondly if it doesn't work on master either there's a good chance this is something something specific to upstream python or the python infrastructure. In that case please report it in a separate issue.
