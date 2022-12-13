From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vitess: init at 15.0.0
Date: Tue, 13 Dec 2022 11:07:41 +0000
Message-ID: <203905.c1348203283@nixpkgs.nixlore.dev>
In-Reply-To: <203905@nixpkgs.nixlore.dev>
References: <203905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203905#issuecomment-1348203283
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vitess.passthru.tests` are failing on all platforms.

so, we do have to explicitly symlink link `$GOPATH/bin` to the build root, and test do pass during normal compilation. is there anything special I need to do to make `passthru.tests` work? how do I run them locally?

EDIT: upon further review, I have been able to resolve some, but not all of the integration test failures. they depend on root and syslog access, so I have disabled them.
