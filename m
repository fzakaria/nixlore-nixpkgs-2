From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP: Added SSH2 and msgpack extensions.
Date: Mon, 14 Dec 2020 07:17:00 +0000
Message-ID: <106867.c744227888@nixpkgs.nixlore.dev>
In-Reply-To: <106867@nixpkgs.nixlore.dev>
References: <106867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106867#issuecomment-744227888
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, do you want to maintain these packages as well as the PHP team? If so you need to make a separate commit to the [maintainer list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix), instructions are in the top of the file.

Also, you cleared out the PR template that contains things like checkboxes describing what's been done. That's never a good practice until your request really doesn't match the template, which it does in this case.

For instance the commit messages doesn't follow the [CONTRIBUTING](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) guidelines.

They should be formatted for example:
`phpExtensions.ssh2: init at 1.2` and `phpExtensions.msgpack: init at 2.1.2`

Is it built on Linux? Is it built on Darwin? Just to know where to start testing this.

@ofborg build php73Extensions.ssh2 php73Extensions.msgpack php74Extensions.ssh2 php74Extensions.msgpack php80Extensions.ssh2 php80Extensions.msgpack
