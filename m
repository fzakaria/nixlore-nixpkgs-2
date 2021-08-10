From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: disable the gdm services as it is redundant
Date: Tue, 10 Aug 2021 19:10:02 +0000
Message-ID: <133304.r726750251@nixpkgs.nixlore.dev>
In-Reply-To: <133304@nixpkgs.nixlore.dev>
References: <133304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133304#pullrequestreview-726750251
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not one of those that experience the issue where gdm won't start at all, as some do in https://github.com/NixOS/nixpkgs/issues/108672, but I can testify that `systemctl status gdm.service` no longer outputs `gdm.service: Two services allocated for the same bus name org.gnome.DisplayManager, refusing operation`. So I think this is good.

Well done! @Artturin .

Reviewed-by: doronbehar <doronbehar@users.noreply.github.com>
