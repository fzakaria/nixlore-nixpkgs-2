From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-oomd has failed start conditions on recent nixos-unstable
Date: Sat, 08 Oct 2022 13:54:40 +0000
Message-ID: <195085.c1272325902@nixpkgs.nixlore.dev>
In-Reply-To: <195085@nixpkgs.nixlore.dev>
References: <195085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195085#issuecomment-1272325902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a check, `whitby` does run with `cgroupsv1`:

`systemctl status` says "Tainted: unmerged-usr:cgroupsv1"

`unmerged-usr` can be ignored, see https://github.com/NixOS/nixpkgs/pull/194331 for details.

I also looked at your system closure, it should work with cgroupsv2, if rebooted. (last reboot 2 years 3 months ago).
