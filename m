From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Fri, 15 Jan 2021 18:17:20 +0000
Message-ID: <104412.c761102676@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-761102676
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see why not, we aren't really using bwrap to protect against steam being a bad actor. 

Eventually the steam runtime will do this for games, so that games can't accidentally (or maliciously) do something like delete your home directory, but not really a concern for steam.
