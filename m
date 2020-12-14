From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-manual: start gradual conversion to markdown
Date: Mon, 14 Dec 2020 15:09:18 +0000
Message-ID: <106847.c744503875@nixpkgs.nixlore.dev>
In-Reply-To: <106847@nixpkgs.nixlore.dev>
References: <106847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106847#issuecomment-744503875
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I do not think it is really possible to achieve the closure size of libxslt + docbook-xsl if we want to use anything but the barest CommonMark implementation. 

Given that Markdown is supposed to be a light-weight, trivial format, it would be quite sad if it required adding gigabytes and hours of build-time dependencies...

Of course, we could disable building the manual by default (see https://github.com/NixOS/nixpkgs/pull/83871) in which case the issue would be moot.
