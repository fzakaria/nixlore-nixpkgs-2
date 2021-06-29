From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Tue, 29 Jun 2021 18:38:13 +0000
Message-ID: <128636.c870825898@nixpkgs.nixlore.dev>
In-Reply-To: <128636@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636#issuecomment-870825898
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You have to use `packageOverrides`.

Sorry, I don't follow, can you expand on this? I only have basic familiarity with Python.

I tried looking for `packageOverrides`, but only see it mentioned in the context of overlays, but I think that's not possible/desired in `python-modules/`? In code, I also cannot find precedent in the `python-modules/` namespace, only in packages outside it that use Python.
