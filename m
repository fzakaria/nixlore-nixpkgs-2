From: "subterfugue" <subterfugue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Thu, 11 Aug 2022 06:44:19 +0000
Message-ID: <185967.c1211607680@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1211607680
X-GitHub-Login: subterfugue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, not runnable from the shell, I had guessed that this is the reason it didn't work, but I suppose it's just intended behavior. `journalctl -u udevmon` seems to hang indefinitely, for whatever reason. Is there another way to get the logs for the service? Is there nothing in the nix code that might imply it's going wrong, just that it doesn't work for me?
