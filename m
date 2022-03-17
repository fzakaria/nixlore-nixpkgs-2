From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Thu, 17 Mar 2022 07:03:41 +0000
Message-ID: <161005.c1070387559@nixpkgs.nixlore.dev>
In-Reply-To: <161005@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#issuecomment-1070387559
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis, I have reduced the scope of this PR to deal only with systemd and removed the dbus-related parts.  Does this enhance its mergeability?

If you need further context, please see also [this comment](https://github.com/NixOS/nixpkgs/pull/160972#issuecomment-1047268404) and the [commit message for #160972](https://github.com/NixOS/nixpkgs/pull/160972/commits/07bedf0159b59b636b8e42e1d0ae05f3d9b31b59).
