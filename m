From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Move `pam_fprintd.so` after `pam_unix.so`
Date: Sat, 13 Apr 2024 18:20:00 +0000
Message-ID: <171140.c2053722785@nixpkgs.nixlore.dev>
In-Reply-To: <171140@nixpkgs.nixlore.dev>
References: <171140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171140#issuecomment-2053722785
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think the current behavior also requires you to press enter
> 
> At least in GDM and GNOME Shell polkit agent, you just put your finger on the fingerprint reader after being prompted, and it authenticates you without any further action.

This may be related to https://github.com/sddm/sddm/pull/1220#issuecomment-1829545241
