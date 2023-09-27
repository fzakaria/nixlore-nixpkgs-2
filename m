From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: suggest using `--runtime` on `systemctl edit`
Date: Wed, 27 Sep 2023 14:52:02 +0000
Message-ID: <252766.c1737562727@nixpkgs.nixlore.dev>
In-Reply-To: <252766@nixpkgs.nixlore.dev>
References: <252766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252766#issuecomment-1737562727
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No but they said they were OK with it, we should def. send a copy upstream
> 
> Still I tend to disagree. I've mentioned (on Telegram) that we also have `set-property` and friends, which would ask the manager to write out unit fragments. Also, IIRC NixOS places all systemd units directly in `/etc/systemd/system/`, which means `--full --runtime` won't work either, since `/etc/` has higher precedence than `/run/`.
> 
> I'm sorry, but this definitely sounds too specific for me, and thus should remain downstream, if anything.

Hm, so you still disagree on the "if you get EPERM, show a generic error message suggesting --runtime" that @bluca suggested, right?
