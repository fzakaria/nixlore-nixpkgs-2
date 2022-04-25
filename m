From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-rime: support custom data dir from environment variable for nixos and nix specially
Date: Mon, 25 Apr 2022 14:53:28 +0000
Message-ID: <167032.c1108680767@nixpkgs.nixlore.dev>
In-Reply-To: <167032@nixpkgs.nixlore.dev>
References: <167032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167032#issuecomment-1108680767
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sway, right? There is a problem on this.

gdm cannot pass `environment.variables` to sway which is disussed recently in a chat room. But we don't know the reason.

> On Apr 25, 2022, at 22:47, olaf ***@***.***> wrote:
> ﻿
> you are right about everything. so after the changes it works for me as well still/again.
> 
> services.xserver.desktopManager.runXdgAutostartIfNone = true;
> didn't solve my issue using sway but there other issues with fcitx and sway so not important.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you were mentioned.
