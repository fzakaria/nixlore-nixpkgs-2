From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.1 -> 247.2
Date: Thu, 24 Dec 2020 07:00:39 +0000
Message-ID: <107067.c750778494@nixpkgs.nixlore.dev>
In-Reply-To: <107067@nixpkgs.nixlore.dev>
References: <107067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107067#issuecomment-750778494
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be the upstream issue. I took a second look at the debug output of `resolved` on my system though, and it also complains about not being able to find `libidn2`:
`libidn2 support is not installed: libidn2.so.0: cannot open shared object file: No such file or directory`
Not sure if that's relevant
