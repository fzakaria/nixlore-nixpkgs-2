From: "removed-user" <removed-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make implications of `security.pam.yubico.enable` more obvious
Date: Fri, 21 Mar 2025 01:57:21 +0000
Message-ID: <166076.c2742046980@nixpkgs.nixlore.dev>
In-Reply-To: <166076@nixpkgs.nixlore.dev>
References: <166076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166076#issuecomment-2742046980
X-GitHub-Login: removed-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The following options are used as defaults within the security.pam.services.<name> module:
>
> security.pam.p11.enable
> security.pam.u2f.enable
> security.pam.yubico.enable
> security.pam.usb.enable
> security.pam.enableOTPW
> services.fprintd.enable
> security.pam.oath.enable
> (security.pam.mount.enable)

Honestly, this seems like a very common/prevalent issue through ought Nixpkgs. There are a lot of modules that by default have options set to something, and in some cases it even seemingly causes the module itself to remain enabled if its ever evaluated
