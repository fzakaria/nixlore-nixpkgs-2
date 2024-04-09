From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Responder: can't get SMB related events
Date: Tue, 09 Apr 2024 09:28:44 +0000
Message-ID: <255281.c2044555139@nixpkgs.nixlore.dev>
In-Reply-To: <255281@nixpkgs.nixlore.dev>
References: <255281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255281#issuecomment-2044555139
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also right now the config can't be changed since it's in the store, shouldn't we patch the script to use another path for the config and store it in /tmp/Responder/Responder.conf ?

Seems like a convenient way to work around the issue. Personally, I'm not a huge fan of putting stuff in `/tmp`as for most people this is more or less another trash bin. Not sure how much patching would be required to use the user's home dir (in perfect world not much :wink: ).
