From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgpg-error fails to cross-compile
Date: Fri, 19 Jun 2020 08:14:50 +0000
Message-ID: <91016.c646505470@nixpkgs.nixlore.dev>
In-Reply-To: <91016@nixpkgs.nixlore.dev>
References: <91016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91016#issuecomment-646505470
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah bisecting stuff that went to staging is a PITA. Especially if it's cross stuff.

@flokli I recognised that 683004d092e6c4b5dc68d40684e8ecf65c87c1fc is part of your list of possible commits. I'm pretty sure this is an upstream problem.
