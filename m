From: "a7p" <a7p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ng mail-fetching broken
Date: Wed, 16 Feb 2022 21:38:05 +0000
Message-ID: <160376.c1042334182@nixpkgs.nixlore.dev>
In-Reply-To: <160376@nixpkgs.nixlore.dev>
References: <160376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160376#issuecomment-1042334182
X-GitHub-Login: a7p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd appreciate, if you could open a bug report there.

but it's not a bug, it's just ignoring a dependency restriction on nixpkgs side. requirements and code regarding imap-tools is exactly the same in paperless-ng and paperless-ngx, also there's no pending PR in paperless-ngx that'd make it work with newer versions of imap-tools. Thank's for pointing me to paperless-ngx - the nature of the tool really requires longvivity.

I could create a PR overriding the used `imap-tools` version - is that the way to go?
