From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken python27Packages.urwid 2.1.1
Date: Sun, 23 Aug 2020 17:31:34 +0000
Message-ID: <94684.c678801957@nixpkgs.nixlore.dev>
In-Reply-To: <94684@nixpkgs.nixlore.dev>
References: <94684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94684#issuecomment-678801957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a PR to disable the python2 tests, however, I'm not sure that upstream is checking the results of python2 anymore as the tests seemed to have issues decoding string correctly. This could be just the tests are python3 only, but I wouldn't use python2.... for anything right now
