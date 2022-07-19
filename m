From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Tue, 19 Jul 2022 04:34:32 +0000
Message-ID: <181543.r1042806457@nixpkgs.nixlore.dev>
In-Reply-To: <181543@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#pullrequestreview-1042806457
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 181543` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- conserver

When trying the test config on darwin I get `ERROR: Master(): can't write pid to /var/run/conserver.pid: Permission denied`, which could be related to test failures too.

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
