From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 17:13:49 +0000
Message-ID: <102675.c721861313@nixpkgs.nixlore.dev>
In-Reply-To: <102675@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#issuecomment-721861313
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yea, tests which do impure things like doing git commands, should be deselected.

Really, we just want to make sure that the package is usable at runtime and there's not any assumptions broken. E.g.  shell commands not working `/bin/bash`, or version incompatibilities with dependencies.
