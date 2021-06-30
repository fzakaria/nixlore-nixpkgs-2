From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Wed, 30 Jun 2021 12:33:43 +0000
Message-ID: <128636.c871363385@nixpkgs.nixlore.dev>
In-Reply-To: <128636@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636#issuecomment-871363385
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How will we prevent a bot from breaking this in the future?

It won't, but I'm the maintainer of the package and I'm now aware of this issue.

> What about adding resolvelib-0_5 to toplevel pythonPackages instead?

As long as Ansible is the only consumer that would result in on unused leaf package. Apart from that we don't support multiple versions of a package within one package set.
