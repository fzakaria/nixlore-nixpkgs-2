From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stunnel does not serve old archives on their website
Date: Wed, 09 Nov 2022 10:12:56 +0000
Message-ID: <200288.c1308519910@nixpkgs.nixlore.dev>
In-Reply-To: <200288@nixpkgs.nixlore.dev>
References: <200288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200288#issuecomment-1308519910
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I was just working on this when I saw your comment sorry. It looks like the url has already been fixed in master: we're now using the /archive path which has old versions, whereas up to 5.66 was using the /download link which failed.

So I think we're good! might want to backport to stable but I don't really care at this point :p
