From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansible-core: fix ansible-galaxy
Date: Wed, 30 Jun 2021 07:30:49 +0000
Message-ID: <128636.c871165462@nixpkgs.nixlore.dev>
In-Reply-To: <128636@nixpkgs.nixlore.dev>
References: <128636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128636#issuecomment-871165462
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can revert the resolvelib bump, as ansible is its only consumer.

How will we prevent a bot from breaking this in the future? I'm a little worried that someone/something will create a PR, and it is approved in hasty review (such as during ZHF), even if we comment it.

> Oops, my bad. Overriding Python dependencies of `pythonPackages` is not allowed, sorry.

What about adding `resolvelib-0_5` to toplevel pythonPackages instead?
