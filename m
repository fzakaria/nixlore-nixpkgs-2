From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd.socket fails after some disconnections.
Date: Wed, 30 Sep 2020 00:05:00 +0000
Message-ID: <99127.c701057576@nixpkgs.nixlore.dev>
In-Reply-To: <99127@nixpkgs.nixlore.dev>
References: <99127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99127#issuecomment-701057576
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be related to connection overload. However I didn't see log lines about that in the past so it isn't clear that was the reason. However in artificial scenarios it does mimic the behaviour.

Otherwise it may be some amount of failed auth attempts. I've increased the log level of sshd itself to monitor this.
