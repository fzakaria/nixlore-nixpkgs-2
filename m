From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Tue, 28 Sep 2021 08:41:01 +0000
Message-ID: <139672.c928981505@nixpkgs.nixlore.dev>
In-Reply-To: <139672@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#issuecomment-928981505
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, 2 nitpicks.
> I wonder if this should be an output of the kernel package itself (e.g. doc), so the correct version is available for every kernel that can be used.

I thought about that as well, but I believe that these man pages are primarily relevant to kernel developers and therefore keeping them up to date with the current state of the kernel development is more important than keeping them in sync with the locally installed kernel.

In addition the Linux kernel packages are platform‐specific whereas these manuals could be installed on any platform.
