From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Wed, 27 Dec 2023 19:25:24 +0000
Message-ID: <257904.c1870569860@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1870569860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but the implementation links the fonts to `/etc`, how did this ever work?

We are patching `kbd` to look in `/etc`:

https://github.com/NixOS/nixpkgs/blob/325b99cf28d7c53b9db3edbcfc610d7d5192507c/pkgs/os-specific/linux/kbd/search-paths.patch#L31
