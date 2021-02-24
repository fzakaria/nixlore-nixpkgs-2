From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_78: 78.4.0 -> 78.8.0
Date: Wed, 24 Feb 2021 14:56:27 +0000
Message-ID: <114030.c785133279@nixpkgs.nixlore.dev>
In-Reply-To: <114030@nixpkgs.nixlore.dev>
References: <114030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114030#issuecomment-785133279
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the noise, I did not mean to ping all these reviewers. I force pushed my local branch while it was still based on master and then it included all the staging commits. Then it auto-requested reviews.

I have replaced the sed call with `substituteInPlace`. It looks like the newest version is `78.8.0` . If you want I can bump it to it. I just chose this specifc minor version because it is what `zeroad` requests, but i guess having a more recent version here is more important.

https://ftp.mozilla.org/pub/firefox/releases/78.8.0esr/
