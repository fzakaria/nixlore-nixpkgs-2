From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.mousepad: allow to disable polkit
Date: Sat, 22 Jul 2023 13:03:35 +0000
Message-ID: <235360.c1646579915@nixpkgs.nixlore.dev>
In-Reply-To: <235360@nixpkgs.nixlore.dev>
References: <235360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235360#issuecomment-1646579915
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fine to me. I think the only difference is it won't [install](https://gitlab.xfce.org/apps/mousepad/-/blob/mousepad-0.6.1/Makefile.am?ref_type=tags#L35) `./share/polkit-1/actions/org.xfce.mousepad.policy`?
