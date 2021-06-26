From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sysctl: dynamic inotify watches or higher defaults
Date: Sat, 26 Jun 2021 13:53:09 +0000
Message-ID: <126777.c869006556@nixpkgs.nixlore.dev>
In-Reply-To: <126777@nixpkgs.nixlore.dev>
References: <126777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126777#issuecomment-869006556
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I am 100% in favor of the `instances` change. It does basically what the kernel devs recommend.

I am a little bit uncertain about the `watches` change. The kernel wants to establish a new, system dependent default here and this PR would raise the limit for older kernels higher then what new kernels would pick on most systems. I don‘t think this is likely to cause any problems, but maybe someone more confident can merge this.
