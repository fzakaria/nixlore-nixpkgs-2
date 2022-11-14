From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Mon, 14 Nov 2022 03:24:56 +0000
Message-ID: <199163.c1313043466@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#issuecomment-1313043466
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a huge :-1: on setting env vars in the wrapper for Emacs unless it's the absolute last resort.

I personally use exwm and start everything through emacs, this would pollute child programs too.
The same goes for a shell in your development environments.

Emacs isn't your typical software, it launches other software and everything we set in the environment is inherited.

> I'm still unable to reproduce this issue on NixOS however and I still think our Emacs should just use the system tzdata rather than using env vars.

:+1:
