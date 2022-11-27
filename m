From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pe-bear: init at 0.6.1
Date: Sun, 27 Nov 2022 18:01:50 +0000
Message-ID: <203139.c1328306456@nixpkgs.nixlore.dev>
In-Reply-To: <203139@nixpkgs.nixlore.dev>
References: <203139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203139#issuecomment-1328306456
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It would be great if we had some `drv.passthru.tests.some-basic-check` test for this in order to make maintenance easier.
> 
> Uncertain if it's easy to test the actual features of this GUI application, but `passthru.tests = testers.testVersion { package = pe-bear; }` could be a great start if `PEbear --version` works fine?

Unfortunately, the app interprets any argument as the PE file to open and has no command line parsing at all. So I can't even test `--version`. :(
