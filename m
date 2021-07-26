From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-socketio_4: drop
Date: Mon, 26 Jul 2021 07:16:14 +0000
Message-ID: <127841.c886442630@nixpkgs.nixlore.dev>
In-Reply-To: <127841@nixpkgs.nixlore.dev>
References: <127841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127841#issuecomment-886442630
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's a Python package that is supposed to be used through `import foobar`, then using a non-standard version of a dependency is not allowed. For applications, you can override the dependencies' versions with `packageOverrides` though.
