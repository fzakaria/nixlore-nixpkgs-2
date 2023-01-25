From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add flashrom to fwupd in order to support StarBook Mk V
Date: Wed, 25 Jan 2023 23:24:11 +0000
Message-ID: <153238.c1404353580@nixpkgs.nixlore.dev>
In-Reply-To: <153238@nixpkgs.nixlore.dev>
References: <153238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153238#issuecomment-1404353580
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danth do you still have the patch lying around to enable `flashrom` in `fwupd`? I tried with an overlay setting `haveFlashrom = true` but it seems meson cannot find `flashrom` for some reason. Did you run into the same issue?
