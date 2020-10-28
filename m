From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-14_x: 14.14.0 -> 14.15.0
Date: Wed, 28 Oct 2020 09:24:20 +0000
Message-ID: <101891.c717807055@nixpkgs.nixlore.dev>
In-Reply-To: <101891@nixpkgs.nixlore.dev>
References: <101891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101891#issuecomment-717807055
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your contribution
>Should this commit be ported to release-20.09? Is this done automatically?

We backport mostly [security-relevant commits](https://gist.github.com/grahamc/c60578c6e6928043d29a427361634df6#what-to-backport), and currently it's done manually.
In this case, I don't think we need to backport it.

>Should nodejs be switched to 14.15, as it has become the Node.js LTS version? Should it be done in 20.10 (or 21.04, I'm not really aware of the versioning scheme)?

yes, we should should switch to nodejs-14_x as the default for 21.03
