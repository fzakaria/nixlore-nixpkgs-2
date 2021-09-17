From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: add caddy webserver support
Date: Fri, 17 Sep 2021 08:59:01 +0000
Message-ID: <132551.c921629776@nixpkgs.nixlore.dev>
In-Reply-To: <132551@nixpkgs.nixlore.dev>
References: <132551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132551#issuecomment-921629776
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry to be adding more work for you.
> Caddy has now support for a virtualHosts attribute in order to not override other configs.
> When you have a moment, could you use that attribute ? (it would enable people to use caddy for other things)

Thanks for the info and thank you for this important work! I rebased and updated my PR. It now includes:

- Support for Nginx and Caddy as webserver
- Updated test script
- Updated release notes

Works fine for me now :)
