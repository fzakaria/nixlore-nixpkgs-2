From: "marcus7070" <marcus7070@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.spyder_3: drop
Date: Wed, 23 Jun 2021 05:08:38 +0000
Message-ID: <127846.c866526120@nixpkgs.nixlore.dev>
In-Reply-To: <127846@nixpkgs.nixlore.dev>
References: <127846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127846#issuecomment-866526120
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> checkPhase could probably be `cq-editor -h`, it's rudimentary but at least would have picked this one up.

I'm wrong, checkPhase can not be `cq-editor -h`, that still requires graphics.

I don't have write access to your fork, so here's a patch that will let v0.1.1 use spyder4.
[spyder4.patch.txt](https://github.com/NixOS/nixpkgs/files/6699028/spyder4.patch.txt)
