From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sway: add enableRealtime option
Date: Thu, 19 Oct 2023 15:32:53 +0000
Message-ID: <259066.c1771230087@nixpkgs.nixlore.dev>
In-Reply-To: <259066@nixpkgs.nixlore.dev>
References: <259066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259066#issuecomment-1771230087
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW my sway desktop started leaking capabilities:
> 
> ```
> $ getpcaps 0
> 0: cap_sys_nice=eip cap_setpcap+i
> ```
> 
> Does the patch still work on your end?

I went back to using the `security.pam.loginLimits` because I am using the Sway module, but can confirm that the patch doesn't seem to work.

CC @Emantor.
